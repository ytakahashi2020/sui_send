module empty::wrap_demo;

use std::string::String;
use sui::object::uid_to_address;

/// 親
public struct Parent has key, store {
    id: UID,
    name: String,
}

/// 子
public struct Child has key, store {
    id: UID,
    note: String,
}

#[allow(lint(self_transfer))]
public fun new_parent(ctx: &mut TxContext) {
    let p = Parent {
        id: object::new(ctx),
        name: b"parent".to_string(),
    };
    transfer::public_transfer(p, ctx.sender());
}

#[allow(lint(self_transfer))]
public fun new_child(ctx: &mut TxContext) {
    let c = Child {
        id: object::new(ctx),
        note: b"child".to_string(),
    };
    transfer::public_transfer(c, ctx.sender());
}

public fun wrap_to_parent(parent: &mut Parent, child: Child) {
    transfer::public_transfer(child, uid_to_address(&parent.id));
}
