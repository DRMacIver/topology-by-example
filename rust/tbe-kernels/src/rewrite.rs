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

    /// The normal form of `after + word`, writing into caller-provided scratch buffers.
    #[inline]
    pub fn normal_form_into(
        &self,
        word: &[u32],
        after: &[u32],
        out: &mut Vec<u32>,
        todo: &mut Vec<u32>,
    ) -> Result<(), Refused> {
        self.letters(word)?;
        self.letters(after)?;
        let a = self.alphabet;
        out.clear();
        out.extend_from_slice(after);
        todo.clear();
        todo.extend(word.iter().rev().copied());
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
        Ok(())
    }

    /// The normal form of `after + word`, where `after` has no left-hand side in it.
    pub fn normal_form(&self, word: &[u32], after: &[u32]) -> Result<Vec<u32>, Refused> {
        let mut out: Vec<u32> = Vec::with_capacity(after.len() + word.len());
        let mut todo: Vec<u32> = Vec::with_capacity(word.len());
        self.normal_form_into(word, after, &mut out, &mut todo)?;
        Ok(out)
    }
}

/// Proof-free Knuth-Bendix completion (`tools/finite_t0_group_certificates.py::KnuthBendix.complete`
/// with `proofs=False`), running entirely inside Rust without Python↔Rust per-word crossings.
///
/// Returns `(rules, peak_rules)` in exact insertion order, or `Err(msg)` if `max_rules` is exceeded
/// or an invalid letter appears.
pub fn kb_complete(
    gens: usize,
    rels: &[Vec<u32>],
    max_rules: usize,
) -> Result<(Vec<(Vec<u32>, Vec<u32>)>, usize), String> {
    use std::cmp::{Ordering, Reverse};
    use std::collections::BinaryHeap;

    #[derive(Eq, PartialEq)]
    struct Item {
        max_len: usize,
        seq: u64,
        u: Vec<u32>,
        v: Vec<u32>,
    }
    impl Ord for Item {
        fn cmp(&self, other: &Self) -> Ordering {
            // Min-heap on (max_len, seq)
            Reverse((self.max_len, self.seq)).cmp(&Reverse((other.max_len, other.seq)))
        }
    }
    impl PartialOrd for Item {
        fn partial_cmp(&self, other: &Self) -> Option<Ordering> {
            Some(self.cmp(other))
        }
    }

    struct RuleSlot {
        lhs: Vec<u32>,
        rhs: Vec<u32>,
        alive: bool,
    }

    let alpha = 2 * gens;
    let mut trie = RewriteTrie::new(alpha);
    // Append-only slots preserve exact Python dict insertion order; `alive` marks active rules.
    let mut slots: Vec<RuleSlot> = Vec::new();
    let mut live_ids: Vec<usize> = Vec::new();
    let mut active_count = 0usize;
    let mut peak_rules = 0usize;
    // Exact prefix/suffix inverted indexes over active rule slots for O(L) overlap discovery.
    let mut by_prefix: FxHashMap<Box<[u32]>, Vec<usize>> = FxHashMap::default();
    let mut by_suffix: FxHashMap<Box<[u32]>, Vec<usize>> = FxHashMap::default();

    let add_rule = |lhs: Vec<u32>,
                    rhs: Vec<u32>,
                    trie: &mut RewriteTrie,
                    slots: &mut Vec<RuleSlot>,
                    live_ids: &mut Vec<usize>,
                    active_count: &mut usize,
                    by_prefix: &mut FxHashMap<Box<[u32]>, Vec<usize>>,
                    by_suffix: &mut FxHashMap<Box<[u32]>, Vec<usize>>|
     -> Result<usize, String> {
        trie.set(&lhs, &rhs).map_err(|e| format!("trie set: {e:?}"))?;
        let id = slots.len();
        let l = lhs.len();
        for ov in 1..l {
            by_prefix
                .entry(lhs[..ov].into())
                .or_default()
                .push(id);
            by_suffix
                .entry(lhs[l - ov..].into())
                .or_default()
                .push(id);
        }
        slots.push(RuleSlot { lhs, rhs, alive: true });
        live_ids.push(id);
        *active_count += 1;
        Ok(id)
    };

    for l in 0..alpha as u32 {
        add_rule(
            vec![l, l ^ 1],
            Vec::new(),
            &mut trie,
            &mut slots,
            &mut live_ids,
            &mut active_count,
            &mut by_prefix,
            &mut by_suffix,
        )?;
    }

    let mut pending: BinaryHeap<Item> = BinaryHeap::new();
    let mut seq = 0u64;
    let push_eq = |u: Vec<u32>, v: Vec<u32>, heap: &mut BinaryHeap<Item>, seq: &mut u64| {
        let max_len = u.len().max(v.len());
        let s = *seq;
        *seq += 1;
        heap.push(Item { max_len, seq: s, u, v });
    };

    for r in rels {
        push_eq(r.clone(), Vec::new(), &mut pending, &mut seq);
    }

    #[inline]
    fn contains_subslice(haystack: &[u32], needle: &[u32]) -> bool {
        let n = needle.len();
        if n == 0 {
            return true;
        }
        if n > haystack.len() {
            return false;
        }
        let first = needle[0];
        let limit = haystack.len() - n;
        let mut i = 0usize;
        while i <= limit {
            if haystack[i] == first && &haystack[i..i + n] == needle {
                return true;
            }
            i += 1;
        }
        false
    }

    let mut out1: Vec<u32> = Vec::with_capacity(64);
    let mut out2: Vec<u32> = Vec::with_capacity(64);
    let mut todo: Vec<u32> = Vec::with_capacity(64);
    let mut matches: Vec<(usize, u8, usize)> = Vec::new(); // (other_id, dir 0=lhs+other / 1=other+lhs, ov)

    while let Some(Item { u, v, .. }) = pending.pop() {
        if active_count > peak_rules {
            peak_rules = active_count;
        }
        if active_count > max_rules {
            return Err("Knuth-Bendix: too many rules".to_string());
        }
        trie.normal_form_into(&u, &[], &mut out1, &mut todo)
            .map_err(|e| format!("nf: {e:?}"))?;
        trie.normal_form_into(&v, &[], &mut out2, &mut todo)
            .map_err(|e| format!("nf: {e:?}"))?;
        if out1 == out2 {
            continue;
        }
        let (lhs, rhs) = if (out1.len(), &out1) > (out2.len(), &out2) {
            (out1.clone(), out2.clone())
        } else {
            (out2.clone(), out1.clone())
        };
        let n = lhs.len();

        // Interreduce LHS: remove rules strictly longer than lhs containing lhs.
        let mut removed: Vec<(Vec<u32>, Vec<u32>)> = Vec::new();
        live_ids.retain(|&id| {
            let slot = &mut slots[id];
            if slot.lhs.len() > n && contains_subslice(&slot.lhs, &lhs) {
                let _ = trie.remove(&slot.lhs);
                slot.alive = false;
                active_count -= 1;
                removed.push((std::mem::take(&mut slot.lhs), std::mem::take(&mut slot.rhs)));
                false
            } else {
                true
            }
        });
        for (other_lhs, other_rhs) in removed {
            push_eq(other_lhs, other_rhs, &mut pending, &mut seq);
        }

        let new_id = add_rule(
            lhs,
            rhs,
            &mut trie,
            &mut slots,
            &mut live_ids,
            &mut active_count,
            &mut by_prefix,
            &mut by_suffix,
        )?;

        // Interreduce RHS
        for &id in &live_ids {
            let needs = {
                let slot = &slots[id];
                slot.rhs.len() >= n && contains_subslice(&slot.rhs, &slots[new_id].lhs)
            };
            if needs {
                let orhs = slots[id].rhs.clone();
                trie.normal_form_into(&orhs, &[], &mut out1, &mut todo)
                    .map_err(|e| format!("nf: {e:?}"))?;
                trie.set(&slots[id].lhs, &out1)
                    .map_err(|e| format!("trie set: {e:?}"))?;
                slots[id].rhs.clear();
                slots[id].rhs.extend_from_slice(&out1);
            }
        }

        // Critical pairs with every active rule (both orders), matching Python's exact order:
        // outer loop over `other` in insertion order (`id`), then `lhs+other` shortest ov first,
        // then `other+lhs` shortest ov first.
        matches.clear();
        let lhs_len = slots[new_id].lhs.len();
        for ov in 1..lhs_len {
            let suf = &slots[new_id].lhs[lhs_len - ov..];
            if let Some(bucket) = by_prefix.get_mut(suf) {
                bucket.retain(|&oid| slots[oid].alive);
                for &oid in bucket.iter() {
                    matches.push((oid, 0, ov));
                }
            }
            let pre = &slots[new_id].lhs[..ov];
            if let Some(bucket) = by_suffix.get_mut(pre) {
                bucket.retain(|&oid| slots[oid].alive);
                for &oid in bucket.iter() {
                    matches.push((oid, 1, ov));
                }
            }
        }
        matches.sort_unstable();

        for &(oid, dir, ov) in &matches {
            if dir == 0 {
                // lhs then other
                let x = &slots[new_id].lhs[..lhs_len - ov];
                let z = &slots[oid].lhs[ov..];
                let r_lhs = &slots[new_id].rhs;
                let r_other = &slots[oid].rhs;
                trie.normal_form_into(z, r_lhs, &mut out1, &mut todo)
                    .map_err(|e| format!("nf: {e:?}"))?;
                trie.normal_form_into(r_other, x, &mut out2, &mut todo)
                    .map_err(|e| format!("nf: {e:?}"))?;
            } else {
                // other then lhs
                let other_len = slots[oid].lhs.len();
                let x = &slots[oid].lhs[..other_len - ov];
                let z = &slots[new_id].lhs[ov..];
                let r_other = &slots[oid].rhs;
                let r_lhs = &slots[new_id].rhs;
                trie.normal_form_into(z, r_other, &mut out1, &mut todo)
                    .map_err(|e| format!("nf: {e:?}"))?;
                trie.normal_form_into(r_lhs, x, &mut out2, &mut todo)
                    .map_err(|e| format!("nf: {e:?}"))?;
            }
            if out1 != out2 {
                push_eq(out1.clone(), out2.clone(), &mut pending, &mut seq);
            }
        }
    }

    let out: Vec<(Vec<u32>, Vec<u32>)> = live_ids
        .into_iter()
        .map(|id| {
            (
                std::mem::take(&mut slots[id].lhs),
                std::mem::take(&mut slots[id].rhs),
            )
        })
        .collect();
    Ok((out, peak_rules))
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

    #[test]
    fn kb_complete_s3() {
        // S_3: <a, b | a^2 = 1, b^3 = 1, (ab)^2 = 1>
        let rels = vec![vec![0, 0], vec![2, 2, 2], vec![0, 2, 0, 2]];
        let (rules, peak) = kb_complete(2, &rels, 100).unwrap();
        assert!(peak >= rules.len());
        let mut trie = RewriteTrie::new(4);
        for (l, r) in &rules {
            trie.set(l, r).unwrap();
        }
        // a^2 = 1, b^3 = 1, (ab)^2 = 1
        assert_eq!(trie.normal_form(&[0, 0], &[]).unwrap(), vec![]);
        assert_eq!(trie.normal_form(&[2, 2, 2], &[]).unwrap(), vec![]);
        assert_eq!(trie.normal_form(&[0, 2, 0, 2], &[]).unwrap(), vec![]);
    }
}
