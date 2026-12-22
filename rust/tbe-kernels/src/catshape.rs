//! Statement-shape extraction for `query_kb._catalogue_shapes` / `_problem_shapes`.
//!
//! Matches Python's `_EXISTS_SHAPE_RE`, `_FORALL_SHAPE_RE`, `_INSTANCE_BINDER_RE`, and ground-cell
//! parsing in `src/topology_by_example/query_kb.py` byte-for-byte.

use std::path::Path;

use crate::par;

/// One parsed atom `(expr_on_X, negated_inner_if_starts_with_not)`.
pub type Atom = (String, Option<String>);

/// Parsed statement shape for a catalogue problem.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum CatShape {
    Exists(Vec<Atom>),
    Forall(Vec<Atom>, Vec<Atom>),
    Cell {
        negated: bool,
        head: String,
        space: String,
    },
}

#[inline]
fn is_word_char(c: char) -> bool {
    c.is_alphanumeric() || c == '_'
}

#[inline]
fn skip_spaces(s: &str) -> &str {
    s.trim_start_matches(' ')
}

fn replace_word_with_x(s: &str, var: &str) -> String {
    if var == "X" || !s.contains(var) {
        return s.to_owned();
    }
    let mut out = String::with_capacity(s.len());
    let mut rest = s;
    let mut prev_word = false;
    while let Some(idx) = rest.find(var) {
        let prefix = &rest[..idx];
        out.push_str(prefix);
        if let Some(last_c) = prefix.chars().next_back() {
            prev_word = is_word_char(last_c);
        }
        let after_idx = idx + var.len();
        let next_word = rest[after_idx..]
            .chars()
            .next()
            .is_some_and(is_word_char);
        if !prev_word && !next_word {
            out.push('X');
            prev_word = true;
        } else {
            out.push_str(var);
            prev_word = var.chars().next_back().is_some_and(is_word_char);
        }
        rest = &rest[after_idx..];
    }
    out.push_str(rest);
    out
}

#[inline]
fn trim_parens_space(s: &str) -> &str {
    s.trim_matches(|c| c == '(' || c == ')' || c == ' ')
}

fn make_atom(raw: &str, var: &str) -> Atom {
    let s = trim_parens_space(raw);
    let sx = if var == "X" {
        s.to_owned()
    } else {
        replace_word_with_x(s, var)
    };
    let inner = sx
        .strip_prefix('¬')
        .map(|t| trim_parens_space(t).to_owned());
    (sx, inner)
}

/// Consume `(\w+ : Type(?:\s*0|\.\{0\})?)` after the leading quantifier.
/// Returns `(var, remaining_str)`.
fn parse_type_binder(s: &str) -> Option<(&str, &str)> {
    let s = skip_spaces(s).strip_prefix('(')?;
    let var_end = s
        .char_indices()
        .find(|&(_, c)| !is_word_char(c))
        .map(|(i, _)| i)
        .unwrap_or(s.len());
    if var_end == 0 {
        return None;
    }
    let var = &s[..var_end];
    let s = skip_spaces(&s[var_end..]).strip_prefix(':')?;
    let s = skip_spaces(s).strip_prefix("Type")?;
    // Optional `(?:\s*0|\.\{0\})?`
    let s = if let Some(r) = s.strip_prefix(".{0}") {
        r
    } else {
        let trimmed = skip_spaces(s);
        if let Some(r) = trimmed.strip_prefix('0') {
            r
        } else {
            s
        }
    };
    let s = s.strip_prefix(')')?;
    Some((var, s))
}

/// Match `^∃\s*\((\w+)\s*:\s*Type(?:\s*0|\.\{0\})?\)\s*\(_\s*:\s*TopologicalSpace\s+\1\)\s*,\s*(.*)$`
fn match_exists(b: &str) -> Option<(&str, &str)> {
    let s = b.strip_prefix('∃')?;
    let (var, s) = parse_type_binder(s)?;
    let s = skip_spaces(s).strip_prefix('(')?;
    let s = s.strip_prefix('_')?;
    let s = skip_spaces(s).strip_prefix(':')?;
    let s = skip_spaces(s).strip_prefix("TopologicalSpace")?;
    // `\s+` — compacted bodies use single ASCII spaces, require at least one space
    if !s.starts_with(' ') {
        return None;
    }
    let s = skip_spaces(s).strip_prefix(var)?;
    let s = s.strip_prefix(')')?;
    let s = skip_spaces(s).strip_prefix(',')?;
    Some((var, skip_spaces(s)))
}

/// Match `^∀\s*\((\w+)\s*:\s*Type(?:\s*0|\.\{0\})?\)\s*[\[\(](?:_\s*:\s*)?TopologicalSpace\s+\1[\]\)]\s*((?:\[[^\]]+\]\s*)*),\s*(.*)$`
fn match_forall(b: &str) -> Option<(&str, Vec<&str>, &str)> {
    let s = b.strip_prefix('∀')?;
    let (var, s) = parse_type_binder(s)?;
    let s = skip_spaces(s);
    let s = s.strip_prefix('[').or_else(|| s.strip_prefix('('))?;
    // Optional `(?:_\s*:\s*)?`
    let s = if let Some(after_u) = s.strip_prefix('_') {
        let after_sp = skip_spaces(after_u);
        if let Some(after_colon) = after_sp.strip_prefix(':') {
            skip_spaces(after_colon)
        } else {
            s
        }
    } else {
        s
    };
    let s = s.strip_prefix("TopologicalSpace")?;
    if !s.starts_with(' ') {
        return None;
    }
    let s = skip_spaces(s).strip_prefix(var)?;
    let s = s.strip_prefix(']').or_else(|| s.strip_prefix(')'))?;
    let mut s = skip_spaces(s);
    let mut binders = Vec::new();
    while let Some(after_l) = s.strip_prefix('[') {
        let end = after_l.find(']')?;
        if end == 0 {
            return None;
        }
        binders.push(&after_l[..end]);
        s = skip_spaces(&after_l[end + 1..]);
    }
    let s = s.strip_prefix(',')?;
    Some((var, binders, skip_spaces(s)))
}

/// Parse one whitespace-compacted Lean statement body into a `CatShape`, matching
/// `query_kb._problem_shapes` verbatim.
pub fn parse_catalogue_shape(b: &str) -> Option<CatShape> {
    if let Some((var, rest)) = match_exists(b) {
        if !rest.contains('∀') && !rest.contains('∃') && !rest.contains('∨') && !rest.contains('→')
        {
            let atoms = rest.split('∧').map(|part| make_atom(part, var)).collect();
            return Some(CatShape::Exists(atoms));
        }
        return None;
    }
    if let Some((var, inst_binders, rest)) = match_forall(b) {
        if !rest.contains('∀') && !rest.contains('∃') {
            let arrows: Vec<&str> = rest.split('→').map(str::trim).collect();
            if arrows.len() >= 2 && !arrows[..arrows.len() - 1].iter().any(|seg| seg.contains('∨'))
            {
                let mut hyps = Vec::with_capacity(inst_binders.len() + arrows.len());
                for ib in inst_binders {
                    hyps.push(make_atom(ib, var));
                }
                for seg in &arrows[..arrows.len() - 1] {
                    for sub in seg.split('∧') {
                        hyps.push(make_atom(sub, var));
                    }
                }
                let concs = arrows[arrows.len() - 1]
                    .split('∨')
                    .map(|disj| make_atom(disj, var))
                    .collect();
                return Some(CatShape::Forall(hyps, concs));
            }
        }
        return None;
    }
    if !b.starts_with('∀') && !b.starts_with('∃') && !b.starts_with("let") {
        let mut neg = false;
        let mut s = trim_parens_space(b);
        if let Some(rest) = s.strip_prefix('¬') {
            neg = true;
            s = trim_parens_space(rest);
        }
        if let Some((head, tail)) = s.split_once(' ') {
            return Some(CatShape::Cell {
                negated: neg,
                head: head.to_owned(),
                space: trim_parens_space(tail).to_owned(),
            });
        }
    }
    None
}

/// Extract whitespace-compacted body of a Lean `def` starting at 1-based `lean_line`,
/// matching `query_kb._catalogue_bodies`.
fn extract_body_from_lines(lines: &[&str], lean_line: usize, joined: &mut String, compacted: &mut String) -> bool {
    joined.clear();
    // (none for a line past the end of the file, as Python's slices)
    for (k, &line) in lines.iter().skip(lean_line.saturating_sub(1)).take(25).enumerate() {
        if k > 0
            && (line.starts_with("def ")
                || line.starts_with("theorem ")
                || line.starts_with("/--")
                || line.starts_with("end ")
                || line.starts_with("section ")
                || line.starts_with("noncomputable def "))
        {
            break;
        }
        if k > 0 {
            joined.push('\n');
        }
        joined.push_str(line);
    }
    let Some(pos) = joined.find(":=") else {
        return false;
    };
    let tail = &joined[pos + 2..];
    compacted.clear();
    for tok in tail.split_whitespace() {
        if !compacted.is_empty() {
            compacted.push(' ');
        }
        compacted.push_str(tok);
    }
    true
}

/// `each` of every problem whose statement is found, with the statement's body (compacted): the
/// files are read in parallel, and one that does not exist has no statements. The error is that
/// of the first file that cannot be read.
fn map_bodies<T: Send>(
    repo_root: &Path,
    file_jobs: &[(String, Vec<(String, usize)>)],
    each: impl Fn(&str) -> Option<T> + Sync,
) -> Result<Vec<(String, T)>, String> {
    let chunks = par::map_indexed(file_jobs, 0, 2, |(rel, items)| {
        let path = repo_root.join(rel);
        let text = match std::fs::read_to_string(&path) {
            Ok(text) => text,
            Err(e) if e.kind() == std::io::ErrorKind::NotFound => return Ok(Vec::new()),
            Err(e) => return Err(format!("{}: {e}", path.display())),
        };
        let lines: Vec<&str> = text.lines().collect();
        let mut out = Vec::with_capacity(items.len());
        let mut joined = String::with_capacity(512);
        let mut compacted = String::with_capacity(512);
        for (qid, lean_line) in items {
            if extract_body_from_lines(&lines, *lean_line, &mut joined, &mut compacted) {
                if let Some(found) = each(&compacted) {
                    out.push((qid.clone(), found));
                }
            }
        }
        Ok(out)
    });
    let mut flat = Vec::new();
    for c in chunks {
        flat.extend(c?);
    }
    Ok(flat)
}

/// `query_kb._catalogue_bodies`: the bodies of the statements, file by file.
pub fn extract_catalogue_bodies_par(
    repo_root: &Path,
    file_jobs: &[(String, Vec<(String, usize)>)],
) -> Result<Vec<(String, String)>, String> {
    map_bodies(repo_root, file_jobs, |body| Some(body.to_owned()))
}

/// Parallel extractor for `query_kb._catalogue_shapes`: reads Lean statement files in parallel,
/// extracts bodies and parses shapes directly without round-tripping body strings through Python,
/// and returns `(qid, CatShape)` sorted by `qid`.
pub fn extract_catalogue_shapes_par(
    repo_root: &Path,
    file_jobs: &[(String, Vec<(String, usize)>)],
) -> Result<Vec<(String, CatShape)>, String> {
    let mut flat = map_bodies(repo_root, file_jobs, parse_catalogue_shape)?;
    flat.sort_unstable_by(|a, b| a.0.cmp(&b.0));
    Ok(flat)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_exists_forall_cell_and_rejected() {
        let ex = parse_catalogue_shape(
            "∃ (Y : Type) (_ : TopologicalSpace Y), (CompactSpace Y) ∧ ¬ T2Space Y",
        );
        assert_eq!(
            ex,
            Some(CatShape::Exists(vec![
                ("CompactSpace X".into(), None),
                ("¬ T2Space X".into(), Some("T2Space X".into())),
            ]))
        );

        let fa = parse_catalogue_shape(
            "∀ (X : Type) [TopologicalSpace X] [CompactSpace X], T2Space X → Foo X ∧ Bar X → (Baz X ∨ ¬ Qux X)",
        );
        assert_eq!(
            fa,
            Some(CatShape::Forall(
                vec![
                    ("CompactSpace X".into(), None),
                    ("T2Space X".into(), None),
                    ("Foo X".into(), None),
                    ("Bar X".into(), None),
                ],
                vec![
                    ("Baz X".into(), None),
                    ("¬ Qux X".into(), Some("Qux X".into())),
                ],
            ))
        );

        let cell = parse_catalogue_shape("¬ (CompactSpace SomeSpace)");
        assert_eq!(
            cell,
            Some(CatShape::Cell {
                negated: true,
                head: "CompactSpace".into(),
                space: "SomeSpace".into(),
            })
        );

        assert_eq!(
            parse_catalogue_shape("∃ (X : Type) (_ : TopologicalSpace X), ∀ x : X, P x"),
            None
        );
        assert_eq!(
            parse_catalogue_shape("∀ (X : Type) [TopologicalSpace X], Foo X ∨ Bar X → Baz X"),
            None
        );
        assert_eq!(
            parse_catalogue_shape("∀ (X : Type) [TopologicalSpace X], Foo X"),
            None
        );
        assert_eq!(parse_catalogue_shape("let n := 3; Foo n"), None);
    }

    #[test]
    fn test_type_universe_variants_and_word_boundary() {
        let ex0 = parse_catalogue_shape(
            "∃ (Y : Type 0) (_ : TopologicalSpace Y), MyYProp Y ∧ Foo Y",
        );
        assert_eq!(
            ex0,
            Some(CatShape::Exists(vec![
                ("MyYProp X".into(), None),
                ("Foo X".into(), None),
            ]))
        );

        let fa0 = parse_catalogue_shape(
            "∀ (Z : Type.{0}) (_ : TopologicalSpace Z) [T2Space Z], P Z → Q Z",
        );
        assert_eq!(
            fa0,
            Some(CatShape::Forall(
                vec![("T2Space X".into(), None), ("P X".into(), None)],
                vec![("Q X".into(), None)],
            ))
        );
    }
}
