//! Forward chaining over π-Base's theorems (`pibase.Prover`, the reference implementation).
//!
//! A theorem is `when ⇒ then`, each side a formula over the properties: an atom (property,
//! value), a conjunction or a disjunction. From given values the prover applies each theorem
//! any of whose properties has a new value, forwards or by contraposition, until nothing is
//! left to apply or a contradiction is found. This module reproduces the Python exactly: the
//! values derived, in order, each with its theorem and the properties it was applied to, and
//! the contradiction with its properties in order.
//!
//! Properties and theorems are numbered by the caller.

use std::collections::VecDeque;

/// A formula over the properties.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Formula {
    Atom(u32, bool),
    And(Vec<Formula>),
    Or(Vec<Formula>),
}

impl Formula {
    pub fn negate(&self) -> Formula {
        match self {
            Formula::Atom(p, v) => Formula::Atom(*p, !*v),
            Formula::And(subs) => Formula::Or(subs.iter().map(Formula::negate).collect()),
            Formula::Or(subs) => Formula::And(subs.iter().map(Formula::negate).collect()),
        }
    }

    /// The properties of the formula, in order of first occurrence.
    pub fn properties(&self) -> Vec<u32> {
        let mut out = Vec::new();
        self.collect(&mut out);
        out
    }

    fn collect(&self, out: &mut Vec<u32>) {
        match self {
            Formula::Atom(p, _) => {
                if !out.contains(p) {
                    out.push(*p);
                }
            }
            Formula::And(subs) | Formula::Or(subs) => subs.iter().for_each(|s| s.collect(out)),
        }
    }

    fn max_property(&self) -> Option<u32> {
        match self {
            Formula::Atom(p, _) => Some(*p),
            Formula::And(subs) | Formula::Or(subs) => subs.iter().filter_map(Formula::max_property).max(),
        }
    }

    /// Three-valued evaluation: true, false, or unknown.
    fn evaluate(&self, values: &[Option<bool>]) -> Option<bool> {
        match self {
            Formula::Atom(p, v) => values[*p as usize].map(|x| x == *v),
            Formula::And(subs) => {
                let mut unknown = false;
                for s in subs {
                    match s.evaluate(values) {
                        Some(false) => return Some(false),
                        None => unknown = true,
                        Some(true) => {}
                    }
                }
                if unknown { None } else { Some(true) }
            }
            Formula::Or(subs) => {
                let mut unknown = false;
                for s in subs {
                    match s.evaluate(values) {
                        Some(true) => return Some(true),
                        None => unknown = true,
                        Some(false) => {}
                    }
                }
                if unknown { None } else { Some(false) }
            }
        }
    }
}

struct Theorem {
    when: Formula,
    then: Formula,
    not_when: Formula,
    when_props: Vec<u32>,
    then_props: Vec<u32>,
}

/// The theorems, prepared once and run from many sets of given values.
pub struct Prover {
    theorems: Vec<Theorem>,
    /// per property: the theorems it occurs in, in order
    by_property: Vec<Vec<u32>>,
}

/// A derived value: (property, value, theorem, the properties it was applied to).
pub type Step = (u32, bool, u32, Vec<u32>);

/// The result of [`Prover::run`].
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Deduction {
    /// the values derived, in order
    pub derived: Vec<Step>,
    /// the contradiction that stopped the run, if any: the theorem and its properties
    pub contradiction: Option<(u32, Vec<u32>)>,
}

fn dedup(props: impl IntoIterator<Item = u32>) -> Vec<u32> {
    let mut out = Vec::new();
    for p in props {
        if !out.contains(&p) {
            out.push(p);
        }
    }
    out
}

struct Run<'a> {
    prover: &'a Prover,
    values: Vec<Option<bool>>,
    queue: VecDeque<u32>,
    queued: Vec<bool>,
    derived: Vec<Step>,
}

/// A contradiction: the theorem and its properties.
type Contradicted = (u32, Vec<u32>);

impl Run<'_> {
    fn mark(&mut self, prop: u32) {
        if let Some(ts) = self.prover.by_property.get(prop as usize) {
            for &t in ts {
                if !self.queued[t as usize] {
                    self.queued[t as usize] = true;
                    self.queue.push_back(t);
                }
            }
        }
    }

    fn force(&mut self, t: u32, f: &Formula, support: &[u32]) -> Result<(), Contradicted> {
        match f {
            Formula::Atom(p, v) => match self.values[*p as usize] {
                None => {
                    self.values[*p as usize] = Some(*v);
                    self.derived.push((*p, *v, t, support.to_vec()));
                    self.mark(*p);
                    Ok(())
                }
                Some(known) if known != *v => {
                    Err((t, dedup(support.iter().copied().chain(std::iter::once(*p)))))
                }
                Some(_) => Ok(()),
            },
            Formula::And(subs) => {
                for s in subs {
                    self.force(t, s, support)?;
                }
                Ok(())
            }
            Formula::Or(subs) => {
                let mut false_props: Vec<u32> = Vec::new();
                let mut unknown: Option<&Formula> = None;
                for s in subs {
                    match s.evaluate(&self.values) {
                        Some(true) => return Ok(()),
                        Some(false) => false_props.extend(s.properties()),
                        // two unknown alternatives: nothing to force
                        None if unknown.is_some() => return Ok(()),
                        None => unknown = Some(s),
                    }
                }
                let support: Vec<u32> = support.iter().copied().chain(false_props).collect();
                match unknown {
                    None => Err((t, dedup(support))),
                    Some(s) => self.force(t, s, &support),
                }
            }
        }
    }

    fn apply(&mut self, t: u32) -> Result<(), Contradicted> {
        let prover = self.prover;
        let th = &prover.theorems[t as usize];
        let av = th.when.evaluate(&self.values);
        let cv = th.then.evaluate(&self.values);
        if av == Some(true) && cv == Some(false) {
            return Err((t, dedup(th.when_props.iter().chain(&th.then_props).copied())));
        }
        if av == Some(true) {
            self.force(t, &th.then, &th.when_props)
        } else if cv == Some(false) {
            self.force(t, &th.not_when, &th.then_props)
        } else {
            Ok(())
        }
    }
}

impl Prover {
    /// The theorems as (when, then), in the order they are applied.
    pub fn new(theorems: Vec<(Formula, Formula)>) -> Self {
        let n_props = theorems
            .iter()
            .flat_map(|(a, b)| [a.max_property(), b.max_property()])
            .flatten()
            .max()
            .map_or(0, |p| p as usize + 1);
        let mut by_property = vec![Vec::new(); n_props];
        let theorems: Vec<Theorem> = theorems
            .into_iter()
            .enumerate()
            .map(|(i, (when, then))| {
                let (when_props, then_props) = (when.properties(), then.properties());
                for p in dedup(when_props.iter().chain(&then_props).copied()) {
                    by_property[p as usize].push(i as u32);
                }
                Theorem { not_when: when.negate(), when, then, when_props, then_props }
            })
            .collect();
        Self { theorems, by_property }
    }

    /// Everything derivable from the given values (property, value; a property once only, in
    /// the order given), or what was derived before the first contradiction.
    pub fn run(&self, given: &[(u32, bool)]) -> Deduction {
        let n_props = given
            .iter()
            .map(|&(p, _)| p as usize + 1)
            .max()
            .unwrap_or(0)
            .max(self.by_property.len());
        let mut run = Run {
            prover: self,
            values: vec![None; n_props],
            queue: VecDeque::new(),
            queued: vec![false; self.theorems.len()],
            derived: Vec::new(),
        };
        for &(p, v) in given {
            run.values[p as usize] = Some(v);
        }
        for &(p, _) in given {
            run.mark(p);
        }
        let mut contradiction = None;
        while let Some(t) = run.queue.pop_front() {
            run.queued[t as usize] = false;
            if let Err(c) = run.apply(t) {
                contradiction = Some(c);
                break;
            }
        }
        Deduction { derived: run.derived, contradiction }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use Formula::{And, Atom, Or};

    #[test]
    fn forwards_and_by_contraposition() {
        // 0 & 1 => 2 ; 3 => 0
        let p = Prover::new(vec![
            (And(vec![Atom(0, true), Atom(1, true)]), Atom(2, true)),
            (Atom(3, true), Atom(0, true)),
        ]);
        let d = p.run(&[(3, true), (1, true)]);
        assert_eq!(d.derived, vec![(0, true, 1, vec![3]), (2, true, 0, vec![0, 1])]);
        assert_eq!(d.contradiction, None);
        // 2 false and 1 true: 0 false (the false alternative supports it), then 3 false
        let d = p.run(&[(2, false), (1, true)]);
        assert_eq!(d.derived, vec![(0, false, 0, vec![2, 1]), (3, false, 1, vec![0])]);
    }

    #[test]
    fn contradiction_stops_the_run() {
        let p = Prover::new(vec![(Atom(0, true), Or(vec![Atom(1, true), Atom(2, true)]))]);
        let d = p.run(&[(0, true), (1, false), (2, false)]);
        assert_eq!(d.contradiction, Some((0, vec![0, 1, 2])));
        let d = p.run(&[(0, true), (1, false)]);
        assert_eq!(d.derived, vec![(2, true, 0, vec![0, 1])]);
    }
}
