//! Boolean filter expression parser and bitset evaluator for study queries.
//!
//! Grammar (lowest to highest precedence):
//!   expr     := iff
//!   iff      := implies (('<->' | '<=>') implies)*
//!   implies  := or (('->' | '=>') or)*
//!   or       := xor (('|' | '||' | 'or') xor)*
//!   xor      := and (('^' | 'xor') and)*
//!   and      := unary (('&' | '&&' | ',' | 'and') unary)*
//!   unary    := ('~' | '!' | 'not') unary | primary
//!   primary  := '(' expr ')' | atom
//!
//! Atoms:
//!   - `true`, `false`, `*`
//!   - `open_problem` / `open-problem`
//!   - `status:<preset>` (e.g. `status:unresolved`, `status:zfc_open`, `status:independent`)
//!   - `axiom:<lit>` (e.g. `axiom:ch`, `axiom:~ch`, `axiom:diamond`)
//!   - `witness_axiom:<lit>` / `refute_axiom:<lit>`
//!   - `problem:<id>`
//!   - `<property-id>` (e.g. `connected`, `t2`, `first-countable`)

use crate::bitset::BitSet;
use crate::table::StudyTable;

#[derive(Debug, Clone, PartialEq, Eq)]
enum Token {
    LParen,
    RParen,
    Not,
    And,
    Or,
    Xor,
    Implies,
    Iff,
    Atom(String),
}

fn tokenize(input: &str) -> Result<Vec<Token>, String> {
    let bytes = input.as_bytes();
    let mut i = 0;
    let mut out = Vec::new();
    while i < bytes.len() {
        let c = bytes[i] as char;
        if c.is_ascii_whitespace() {
            i += 1;
            continue;
        }
        match c {
            '(' => {
                out.push(Token::LParen);
                i += 1;
            }
            ')' => {
                out.push(Token::RParen);
                i += 1;
            }
            '~' | '!' => {
                out.push(Token::Not);
                i += 1;
            }
            ',' => {
                out.push(Token::And);
                i += 1;
            }
            '&' => {
                if i + 1 < bytes.len() && bytes[i + 1] == b'&' {
                    i += 2;
                } else {
                    i += 1;
                }
                out.push(Token::And);
            }
            '|' => {
                if i + 1 < bytes.len() && bytes[i + 1] == b'|' {
                    i += 2;
                } else {
                    i += 1;
                }
                out.push(Token::Or);
            }
            '^' => {
                out.push(Token::Xor);
                i += 1;
            }
            '-' if i + 1 < bytes.len() && bytes[i + 1] == b'>' => {
                out.push(Token::Implies);
                i += 2;
            }
            '=' if i + 1 < bytes.len() && bytes[i + 1] == b'>' => {
                out.push(Token::Implies);
                i += 2;
            }
            '<' if i + 2 < bytes.len()
                && (bytes[i + 1] == b'-' || bytes[i + 1] == b'=')
                && bytes[i + 2] == b'>' =>
            {
                out.push(Token::Iff);
                i += 3;
            }
            '*' => {
                out.push(Token::Atom("*".to_string()));
                i += 1;
            }
            _ => {
                // Read an identifier or prefix:value token (allowing `~` inside value after `:`).
                let start = i;
                let mut seen_colon = false;
                while i < bytes.len() {
                    let ch = bytes[i] as char;
                    if ch == ':' && !seen_colon {
                        seen_colon = true;
                        i += 1;
                        continue;
                    }
                    if ch.is_ascii_alphanumeric()
                        || ch == '-'
                        || ch == '_'
                        || (seen_colon && ch == '~')
                    {
                        // Stop before `->` operator.
                        if ch == '-' && i + 1 < bytes.len() && bytes[i + 1] == b'>' {
                            break;
                        }
                        i += 1;
                    } else {
                        break;
                    }
                }
                if i == start {
                    return Err(format!("unexpected character {c:?} at position {i} in {input:?}"));
                }
                let word = &input[start..i];
                match word.to_ascii_lowercase().as_str() {
                    "and" => out.push(Token::And),
                    "or" => out.push(Token::Or),
                    "xor" => out.push(Token::Xor),
                    "not" => out.push(Token::Not),
                    _ => out.push(Token::Atom(word.to_string())),
                }
            }
        }
    }
    Ok(out)
}

#[derive(Debug, Clone)]
pub enum Expr {
    True,
    False,
    Prop(usize),
    Status(String),
    OpenProblem,
    Problem(String),
    Axiom(String),
    WitnessAxiom(String),
    RefuteAxiom(String),
    Not(Box<Expr>),
    And(Box<Expr>, Box<Expr>),
    Or(Box<Expr>, Box<Expr>),
    Xor(Box<Expr>, Box<Expr>),
    Implies(Box<Expr>, Box<Expr>),
    Iff(Box<Expr>, Box<Expr>),
}

struct Parser<'a> {
    tokens: Vec<Token>,
    pos: usize,
    table: &'a StudyTable,
}

impl<'a> Parser<'a> {
    fn peek(&self) -> Option<&Token> {
        self.tokens.get(self.pos)
    }

    fn next(&mut self) -> Option<Token> {
        if self.pos < self.tokens.len() {
            let t = self.tokens[self.pos].clone();
            self.pos += 1;
            Some(t)
        } else {
            None
        }
    }

    fn parse_iff(&mut self) -> Result<Expr, String> {
        let mut lhs = self.parse_implies()?;
        while matches!(self.peek(), Some(Token::Iff)) {
            self.next();
            let rhs = self.parse_implies()?;
            lhs = Expr::Iff(Box::new(lhs), Box::new(rhs));
        }
        Ok(lhs)
    }

    fn parse_implies(&mut self) -> Result<Expr, String> {
        let mut lhs = self.parse_or()?;
        while matches!(self.peek(), Some(Token::Implies)) {
            self.next();
            let rhs = self.parse_or()?;
            lhs = Expr::Implies(Box::new(lhs), Box::new(rhs));
        }
        Ok(lhs)
    }

    fn parse_or(&mut self) -> Result<Expr, String> {
        let mut lhs = self.parse_xor()?;
        while matches!(self.peek(), Some(Token::Or)) {
            self.next();
            let rhs = self.parse_xor()?;
            lhs = Expr::Or(Box::new(lhs), Box::new(rhs));
        }
        Ok(lhs)
    }

    fn parse_xor(&mut self) -> Result<Expr, String> {
        let mut lhs = self.parse_and()?;
        while matches!(self.peek(), Some(Token::Xor)) {
            self.next();
            let rhs = self.parse_and()?;
            lhs = Expr::Xor(Box::new(lhs), Box::new(rhs));
        }
        Ok(lhs)
    }

    fn parse_and(&mut self) -> Result<Expr, String> {
        let mut lhs = self.parse_unary()?;
        while matches!(self.peek(), Some(Token::And)) {
            self.next();
            let rhs = self.parse_unary()?;
            lhs = Expr::And(Box::new(lhs), Box::new(rhs));
        }
        Ok(lhs)
    }

    fn parse_unary(&mut self) -> Result<Expr, String> {
        if matches!(self.peek(), Some(Token::Not)) {
            self.next();
            let inner = self.parse_unary()?;
            return Ok(Expr::Not(Box::new(inner)));
        }
        self.parse_primary()
    }

    fn parse_primary(&mut self) -> Result<Expr, String> {
        match self.next() {
            Some(Token::LParen) => {
                let e = self.parse_iff()?;
                match self.next() {
                    Some(Token::RParen) => Ok(e),
                    other => Err(format!("expected ')', found {other:?}")),
                }
            }
            Some(Token::Atom(atom)) => self.parse_atom(&atom),
            other => Err(format!("unexpected token {other:?} in filter expression")),
        }
    }

    fn parse_atom(&self, atom: &str) -> Result<Expr, String> {
        if let Some((prefix, val)) = atom.split_once(':') {
            if val.is_empty() {
                return Err(format!("empty value in {atom:?}"));
            }
            return match prefix.to_ascii_lowercase().as_str() {
                "status" => {
                    // Validate eagerly.
                    let _ = self.table.status_preset(val)?;
                    Ok(Expr::Status(val.to_string()))
                }
                "axiom" => Ok(Expr::Axiom(val.to_string())),
                "witness_axiom" | "witness-axiom" => Ok(Expr::WitnessAxiom(val.to_string())),
                "refute_axiom" | "refute-axiom" => Ok(Expr::RefuteAxiom(val.to_string())),
                "problem" => Ok(Expr::Problem(val.to_string())),
                _ => Err(format!(
                    "unknown predicate prefix {prefix:?} in {atom:?}; \
                     expected status:, axiom:, witness_axiom:, refute_axiom:, or problem:"
                )),
            };
        }
        match atom.to_ascii_lowercase().as_str() {
            "true" | "*" => Ok(Expr::True),
            "false" => Ok(Expr::False),
            "open_problem" | "open-problem" => Ok(Expr::OpenProblem),
            _ => {
                if let Ok(idx) = self.table.prop_idx(atom) {
                    Ok(Expr::Prop(idx))
                } else if self.table.ambient.iter().any(|a| a == atom) {
                    Ok(Expr::True)
                } else {
                    Err(self.table.prop_idx(atom).unwrap_err())
                }
            }
        }
    }
}

/// Extract all bare property names referenced by a filter expression (ignoring `status:`,
/// `axiom:`, `problem:`, `open_problem`, `true`, `false`, `*`).
pub fn expr_properties(input: &str) -> Result<Vec<String>, String> {
    let trimmed = input.trim();
    if trimmed.is_empty() {
        return Ok(Vec::new());
    }
    let tokens = tokenize(trimmed)?;
    let mut out = Vec::new();
    for tok in tokens {
        if let Token::Atom(a) = tok {
            if a.contains(':') {
                continue;
            }
            let low = a.to_ascii_lowercase();
            if matches!(low.as_str(), "true" | "false" | "*" | "open_problem" | "open-problem") {
                continue;
            }
            if !out.contains(&a) {
                out.push(a);
            }
        }
    }
    Ok(out)
}

pub fn eval_expr(table: &StudyTable, input: &str) -> Result<BitSet, String> {
    let trimmed = input.trim();
    if trimmed.is_empty() {
        return Ok(table.all_mask());
    }
    let tokens = tokenize(trimmed)?;
    if tokens.is_empty() {
        return Ok(table.all_mask());
    }
    let mut parser = Parser {
        tokens,
        pos: 0,
        table,
    };
    let expr = parser.parse_iff()?;
    if parser.pos < parser.tokens.len() {
        return Err(format!(
            "unexpected trailing token {:?} in filter expression {input:?}",
            parser.tokens[parser.pos]
        ));
    }
    Ok(eval_ast(table, &expr))
}

fn eval_ast(table: &StudyTable, expr: &Expr) -> BitSet {
    match expr {
        Expr::True => table.all_mask(),
        Expr::False => BitSet::empty(table.num_rows),
        Expr::Prop(i) => table.pos[*i].clone(),
        Expr::Status(s) => table.status_preset(s).expect("validated during parse"),
        Expr::OpenProblem => table.open_problem_bits.clone(),
        Expr::Problem(pid) => table
            .problem_to_bits
            .get(pid)
            .cloned()
            .unwrap_or_else(|| BitSet::empty(table.num_rows)),
        Expr::Axiom(ax) => table.axiom_mask(ax),
        Expr::WitnessAxiom(ax) => table.witness_axiom_mask(ax),
        Expr::RefuteAxiom(ax) => table.refute_axiom_mask(ax),
        Expr::Not(inner) => eval_ast(table, inner).not(),
        Expr::And(a, b) => eval_ast(table, a).and(&eval_ast(table, b)),
        Expr::Or(a, b) => eval_ast(table, a).or(&eval_ast(table, b)),
        Expr::Xor(a, b) => eval_ast(table, a).xor(&eval_ast(table, b)),
        Expr::Implies(a, b) => eval_ast(table, a).not().or(&eval_ast(table, b)),
        Expr::Iff(a, b) => eval_ast(table, a).xor(&eval_ast(table, b)).not(),
    }
}

/// Evaluate a status specification: either a single preset name or a boolean expression over
/// status presets (e.g. `"unresolved | cond_refuted_only"` or `"~zfc_witness"`).
pub fn eval_status_spec(table: &StudyTable, spec: &str) -> Result<BitSet, String> {
    let trimmed = spec.trim();
    if trimmed.is_empty() {
        return table.status_preset("unresolved");
    }
    if let Ok(bs) = table.status_preset(trimmed) {
        return Ok(bs);
    }
    // Rewrite bare status tokens into `status:<tok>` and evaluate with the full boolean parser.
    let tokens = tokenize(trimmed)?;
    let mut rewritten = String::new();
    for tok in tokens {
        match tok {
            Token::LParen => rewritten.push('('),
            Token::RParen => rewritten.push(')'),
            Token::Not => rewritten.push('!'),
            Token::And => rewritten.push_str(" & "),
            Token::Or => rewritten.push_str(" | "),
            Token::Xor => rewritten.push_str(" ^ "),
            Token::Implies => rewritten.push_str(" -> "),
            Token::Iff => rewritten.push_str(" <-> "),
            Token::Atom(a) => {
                if a.contains(':') || a == "*" || a.eq_ignore_ascii_case("true") || a.eq_ignore_ascii_case("false") {
                    rewritten.push_str(&a);
                } else {
                    rewritten.push_str("status:");
                    rewritten.push_str(&a);
                }
            }
        }
    }
    eval_expr(table, &rewritten)
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::table::{RowInput, RowStatus};

    fn sample_table() -> StudyTable {
        let rows = vec![
            RowInput {
                pattern: "00".into(),
                status: RowStatus::ZfcWitness,
                open_problems: vec![],
                witness_ctx_ids: vec![],
                refute_ctx_ids: vec![],
                zfc_recipe: Some("s00".into()),
                cond_witnesses: vec![],
                cond_refutations: vec![],
                pending_on: vec![],
            },
            RowInput {
                pattern: "10".into(),
                status: RowStatus::Independent,
                open_problems: vec![],
                witness_ctx_ids: vec![0],
                refute_ctx_ids: vec![1],
                zfc_recipe: None,
                cond_witnesses: vec![(0, "w10".into())],
                cond_refutations: vec![(1, "thm1".into())],
                pending_on: vec![],
            },
            RowInput {
                pattern: "01".into(),
                status: RowStatus::CondWitnessOnly,
                open_problems: vec!["prob-a".into()],
                witness_ctx_ids: vec![0],
                refute_ctx_ids: vec![],
                zfc_recipe: None,
                cond_witnesses: vec![(0, "w01".into())],
                cond_refutations: vec![],
                pending_on: vec![],
            },
            RowInput {
                pattern: "11".into(),
                status: RowStatus::Unresolved,
                open_problems: vec![],
                witness_ctx_ids: vec![],
                refute_ctx_ids: vec![],
                zfc_recipe: None,
                cond_witnesses: vec![],
                cond_refutations: vec![],
                pending_on: vec![],
            },
        ];
        StudyTable::build(
            "toy".into(),
            "Toy".into(),
            "sparse".into(),
            vec!["alpha".into(), "beta".into()],
            vec![],
            1,
            false,
            true,
            vec![vec!["ch".into()], vec!["~ch".into()]],
            rows,
        )
        .unwrap()
    }

    #[test]
    fn test_expr_operators_and_metadata() {
        let t = sample_table();
        assert_eq!(eval_expr(&t, "alpha & ~beta").unwrap().iter_ones().collect::<Vec<_>>(), vec![1]);
        assert_eq!(eval_expr(&t, "alpha, ~beta").unwrap().iter_ones().collect::<Vec<_>>(), vec![1]);
        assert_eq!(eval_expr(&t, "alpha -> beta").unwrap().iter_ones().collect::<Vec<_>>(), vec![0, 2, 3]);
        assert_eq!(eval_expr(&t, "alpha <-> beta").unwrap().iter_ones().collect::<Vec<_>>(), vec![0, 3]);
        assert_eq!(eval_expr(&t, "axiom:ch").unwrap().iter_ones().collect::<Vec<_>>(), vec![1, 2]);
        assert_eq!(eval_expr(&t, "refute_axiom:~ch").unwrap().iter_ones().collect::<Vec<_>>(), vec![1]);
        assert_eq!(eval_expr(&t, "open_problem").unwrap().iter_ones().collect::<Vec<_>>(), vec![2]);
        assert_eq!(eval_expr(&t, "problem:prob-a").unwrap().iter_ones().collect::<Vec<_>>(), vec![2]);
        assert_eq!(eval_status_spec(&t, "unresolved | independent").unwrap().iter_ones().collect::<Vec<_>>(), vec![1, 3]);
    }
}
