//! Normal forms in a string rewriting system: the kernel of
//! `tools/finite_t0_group_certificates.py`'s `KnuthBendix.normal_form`.
//!
//! The Python reference (`KnuthBendix.normal_form_reference`) keeps the left-hand sides of its
//! rules read backwards in a trie, appends the letters of a word one at a time and rewrites the
//! shortest left-hand side that the word so far ends with. This is the same trie and the same
//! loop over machine integers; the Python class tells it of every rule it adds, removes or
//! changes the right-hand side of, and asks it for normal forms (hundreds of thousands in one
//! completion).
//!
//! As in the reference, no left-hand side lies inside another: a whole one ends its branch of
//! the trie. Letters are `0..alphabet`.

use rustc_hash::FxHashMap;

/// The rules of a rewriting system, for [`RewriteTrie::normal_form`].
#[derive(Debug, Clone)]
pub struct RewriteTrie {
    alphabet: usize,
    /// `nodes[n * alphabet + x]`: for node `n` (0 the root) and letter `x`, 0 for nothing,
    /// `m > 0` for the node `m`, `-(r + 1)` for the rule `r`
    nodes: Vec<i32>,
    /// node slots no longer in use
    free: Vec<u32>,
    /// the right-hand sides, backwards (as they are pushed on the letters still to read)
    reversed_rhs: Vec<Vec<u32>>,
    /// rule slots no longer in use
    free_rules: Vec<u32>,
    by_lhs: FxHashMap<Vec<u32>, u32>,
}

/// Why a request was refused.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Refused {
    /// a letter is not below the alphabet's size
    Letter,
    /// an empty left-hand side, or one that lies inside another or has another inside it
    Overlap,
    /// no rule with that left-hand side
    Missing,
}

impl RewriteTrie {
    pub fn new(alphabet: usize) -> Self {
        RewriteTrie {
            alphabet,
            nodes: vec![0; alphabet],
            free: Vec::new(),
            reversed_rhs: Vec::new(),
            free_rules: Vec::new(),
            by_lhs: FxHashMap::default(),
        }
    }

    pub fn len(&self) -> usize {
        self.by_lhs.len()
    }

    pub fn is_empty(&self) -> bool {
        self.by_lhs.is_empty()
    }

    fn letters(&self, word: &[u32]) -> Result<(), Refused> {
        if word.iter().all(|&x| (x as usize) < self.alphabet) {
            Ok(())
        } else {
            Err(Refused::Letter)
        }
    }

    fn new_node(&mut self) -> u32 {
        if let Some(n) = self.free.pop() {
            return n;
        }
        let n = self.nodes.len() / self.alphabet;
        self.nodes.resize(self.nodes.len() + self.alphabet, 0);
        n as u32
    }

    /// Add the rule `lhs -> rhs`, or give the rule `lhs` the right-hand side `rhs`.
    pub fn set(&mut self, lhs: &[u32], rhs: &[u32]) -> Result<(), Refused> {
        self.letters(lhs)?;
        self.letters(rhs)?;
        let reversed: Vec<u32> = rhs.iter().rev().copied().collect();
        if let Some(&rule) = self.by_lhs.get(lhs) {
            self.reversed_rhs[rule as usize] = reversed;
            return Ok(());
        }
        if lhs.is_empty() || self.alphabet == 0 {
            return Err(Refused::Overlap);
        }
        // the path must be free of rules, and must not end at a node
        let mut node = 0usize;
        for &x in lhs[1..].iter().rev() {
            let entry = self.nodes[node * self.alphabet + x as usize];
            if entry < 0 {
                return Err(Refused::Overlap);
            }
            if entry == 0 {
                node = usize::MAX;
                break;
            }
            node = entry as usize;
        }
        if node != usize::MAX && self.nodes[node * self.alphabet + lhs[0] as usize] != 0 {
            return Err(Refused::Overlap);
        }
        let rule = match self.free_rules.pop() {
            Some(r) => {
                self.reversed_rhs[r as usize] = reversed;
                r
            }
            None => {
                self.reversed_rhs.push(reversed);
                (self.reversed_rhs.len() - 1) as u32
            }
        };
        let mut node = 0usize;
        for &x in lhs[1..].iter().rev() {
            let at = node * self.alphabet + x as usize;
            if self.nodes[at] == 0 {
                let made = self.new_node();
                self.nodes[at] = made as i32;
            }
            node = self.nodes[at] as usize;
        }
        self.nodes[node * self.alphabet + lhs[0] as usize] = -(rule as i32 + 1);
        self.by_lhs.insert(lhs.to_vec(), rule);
        Ok(())
    }

    /// Remove the rule with the left-hand side `lhs`.
    pub fn remove(&mut self, lhs: &[u32]) -> Result<(), Refused> {
        let rule = self.by_lhs.remove(lhs).ok_or(Refused::Missing)?;
        self.free_rules.push(rule);
        self.reversed_rhs[rule as usize] = Vec::new();
        let mut path = vec![0usize];
        for &x in lhs[1..].iter().rev() {
            let node = *path.last().unwrap();
            path.push(self.nodes[node * self.alphabet + x as usize] as usize);
        }
        // (the letters that lead to the nodes of the path, the deepest first: lhs[0], lhs[1], ...)
        for (&node, &x) in path.iter().rev().zip(lhs) {
            self.nodes[node * self.alphabet + x as usize] = 0;
            let row = &self.nodes[node * self.alphabet..(node + 1) * self.alphabet];
            if node == 0 || row.iter().any(|&e| e != 0) {
                break;
            }
            self.free.push(node as u32);
        }
        Ok(())
    }

    /// The normal form of `after + word`, where `after` has no left-hand side in it.
    pub fn normal_form(&self, word: &[u32], after: &[u32]) -> Result<Vec<u32>, Refused> {
        self.letters(word)?;
        self.letters(after)?;
        let a = self.alphabet;
        let mut out: Vec<u32> = Vec::with_capacity(after.len() + word.len());
        out.extend_from_slice(after);
        let mut todo: Vec<u32> = word.iter().rev().copied().collect();
        while let Some(x) = todo.pop() {
            out.push(x);
            let mut entry = self.nodes[x as usize];
            if entry == 0 {
                continue;
            }
            let mut i = out.len() - 1;
            loop {
                if entry < 0 {
                    out.truncate(i);
                    todo.extend_from_slice(&self.reversed_rhs[(-entry - 1) as usize]);
                    break;
                }
                if i == 0 {
                    break;
                }
                i -= 1;
                entry = self.nodes[entry as usize * a + out[i] as usize];
                if entry == 0 {
                    break;
                }
            }
        }
        Ok(out)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn free_group_and_a_relator() {
        // letters 0, 1 = a, a⁻¹ and 2, 3 = b, b⁻¹; free reduction and aaa -> ()
        let mut t = RewriteTrie::new(4);
        for (x, y) in [(0, 1), (1, 0), (2, 3), (3, 2)] {
            t.set(&[x, y], &[]).unwrap();
        }
        t.set(&[0, 0, 0], &[]).unwrap();
        t.set(&[1, 1], &[0]).unwrap();
        assert_eq!(t.normal_form(&[0, 2, 3, 1, 2], &[]).unwrap(), vec![2]);
        assert_eq!(t.normal_form(&[0, 0, 0, 0], &[2]).unwrap(), vec![2, 0]);
        assert_eq!(t.normal_form(&[1, 1, 1], &[]).unwrap(), vec![]);
        // a left-hand side inside another is refused, either way round
        assert_eq!(t.set(&[2, 0, 0, 0], &[]), Err(Refused::Overlap));
        assert_eq!(t.set(&[0, 0], &[]), Err(Refused::Overlap));
        assert_eq!(t.set(&[5], &[]), Err(Refused::Letter));
        // a new right-hand side, and removal
        t.set(&[1, 1], &[2]).unwrap();
        assert_eq!(t.normal_form(&[1, 1], &[]).unwrap(), vec![2]);
        t.remove(&[0, 0, 0]).unwrap();
        assert_eq!(t.remove(&[0, 0, 0]), Err(Refused::Missing));
        assert_eq!(t.normal_form(&[0, 0, 0, 0], &[]).unwrap(), vec![0, 0, 0, 0]);
        t.set(&[0, 0], &[3]).unwrap();
        assert_eq!(t.normal_form(&[0, 0, 0, 0], &[]).unwrap(), vec![3, 3]);
        assert_eq!(t.len(), 6);
    }
}
