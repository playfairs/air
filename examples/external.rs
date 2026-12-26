use atom_air::{Block, Exit, Function, Inst, Module, Signature, Type, Value, verify};

fn main() -> Result<(), String> {
    let module = Module {
        functions: vec![Function {
            name: "answer".into(),
            sig: Signature {
                params: vec![],
                result: Type::I32,
            },
            locals: vec![],
            values: vec![Type::I32],
            blocks: vec![Block {
                code: vec![Inst::Const(0, Value::Int(42))],
                exit: Exit::Return(Some(0)),
            }],
        }],
        ..Module::default()
    };
    verify(&module)?;
    println!("{module:#?}");
    Ok(())
}
