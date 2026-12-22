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

    /// The normal form of `after + word`, writing into caller-provided scratch buffers,
    /// without re-checking that all letters are `< self.alphabet`.
    #[inline]
    fn normal_form_unchecked(
        &self,
        word: &[u32],
        after: &[u32],
        out: &mut Vec<u32>,
        todo: &mut Vec<u32>,
    ) {
        let a = self.alphabet;
        let nodes = self.nodes.as_slice();
        let rev_rhs = self.reversed_rhs.as_slice();
        out.clear();
        out.extend_from_slice(after);
        todo.clear();
        let mut wi = 0usize;
        let wlen = word.len();
        loop {
            let x = if let Some(t) = todo.pop() {
                t
            } else if wi < wlen {
                let c = unsafe { *word.get_unchecked(wi) };
                wi += 1;
                c
            } else {
                break;
            };
            out.push(x);
            let mut entry = unsafe { *nodes.get_unchecked(x as usize) };
            if entry == 0 {
                continue;
            }
            let mut i = out.len() - 1;
            loop {
                if entry < 0 {
                    out.truncate(i);
                    let rhs = unsafe { rev_rhs.get_unchecked((-entry - 1) as usize) };
                    if !rhs.is_empty() {
                        todo.extend_from_slice(rhs);
                    }
                    break;
                }
                if i == 0 {
                    break;
                }
                i -= 1;
                let prev = unsafe { *out.get_unchecked(i) };
                entry = unsafe { *nodes.get_unchecked(entry as usize * a + prev as usize) };
                if entry == 0 {
                    break;
                }
            }
        }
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
        self.normal_form_unchecked(word, after, out, todo);
        Ok(())
    }

    /// The normal form of `after + word`, where `after` has no left-hand side in it.
    pub fn normal_form(&self, word: &[u32], after: &[u32]) -> Result<Vec<u32>, Refused> {
        let mut out: Vec<u32> = Vec::with_capacity(after.len() + word.len());
        let mut todo: Vec<u32> = Vec::with_capacity(word.len());
        self.normal_form_into(word, after, &mut out, &mut todo)?;
        Ok(out)
    }

    /// Enumerate freely reduced short words of length `1..=max_len` (excluding conjugates
    /// `w[0] == w[-1] ^ 1`) in exact `short_words(gens, max_len)` order and return every
    /// `(w, n)` with `2 <= n <= max_power` where `nf(w) != []` and `nf(w^n) == []` (stopping
    /// at the smallest such `n` per word).
    pub fn find_torsion_candidates(
        &self,
        gens: usize,
        max_len: usize,
        max_power: usize,
    ) -> Result<Vec<(Vec<u32>, usize)>, Refused> {
        let alpha = (2 * gens) as u32;
        if alpha as usize > self.alphabet {
            return Err(Refused::Letter);
        }
        let mut words: Vec<Vec<u32>> = Vec::new();
        let mut frontier: Vec<Vec<u32>> = vec![Vec::new()];
        for _ in 0..max_len {
            let mut nxt: Vec<Vec<u32>> = Vec::new();
            for w in &frontier {
                for x in 0..alpha {
                    if w.last().copied() == Some(x ^ 1) {
                        continue;
                    }
                    let mut nw = Vec::with_capacity(w.len() + 1);
                    nw.extend_from_slice(w);
                    nw.push(x);
                    nxt.push(nw);
                }
            }
            words.extend(nxt.iter().cloned());
            frontier = nxt;
        }
        let mut out: Vec<(Vec<u32>, usize)> = Vec::new();
        let mut cur: Vec<u32> = Vec::with_capacity(64);
        let mut next: Vec<u32> = Vec::with_capacity(64);
        let mut todo: Vec<u32> = Vec::with_capacity(64);
        for w in words {
            if w.len() > 1 && w[0] == (w[w.len() - 1] ^ 1) {
                continue;
            }
            self.normal_form_into(&w, &[], &mut cur, &mut todo)?;
            if cur.is_empty() {
                continue;
            }
            for n in 2..=max_power {
                self.normal_form_into(&w, &cur, &mut next, &mut todo)?;
                if next.is_empty() {
                    out.push((w, n));
                    break;
                }
                std::mem::swap(&mut cur, &mut next);
            }
        }
        Ok(out)
    }
}

const KB_HASH_BASE: u64 = 0x9e3779b97f4a7c15;

/// Compact reverse-suffix trie specialized for `kb_complete`, storing reversed right-hand sides
/// in a single flat arena (no per-rule heap allocations) and indexing `u8`/`u32` letters directly.
struct KbTrie<T: Copy> {
    alphabet: usize,
    nodes: Vec<i32>,
    free: Vec<u32>,
    rhs_arena: Vec<T>,
    rhs_spans: Vec<(u32, u16)>,
    free_rules: Vec<u32>,
    by_lhs: FxHashMap<Vec<T>, u32>,
}

impl<T: KbLetter> KbTrie<T> {
    fn new(alphabet: usize) -> Self {
        Self {
            alphabet,
            nodes: vec![0; alphabet],
            free: Vec::new(),
            rhs_arena: Vec::with_capacity(4096),
            rhs_spans: Vec::with_capacity(256),
            free_rules: Vec::new(),
            by_lhs: FxHashMap::default(),
        }
    }

    #[inline]
    fn new_node(&mut self) -> u32 {
        match self.free.pop() {
            Some(node) => node,
            None => {
                let node = (self.nodes.len() / self.alphabet) as u32;
                self.nodes.resize(self.nodes.len() + self.alphabet, 0);
                node
            }
        }
    }

    fn alloc_rhs(&mut self, rhs: &[T]) -> (u32, u16) {
        let off = self.rhs_arena.len() as u32;
        self.rhs_arena.extend(rhs.iter().rev().copied());
        (off, rhs.len() as u16)
    }

    fn set(&mut self, lhs: &[T], rhs: &[T]) -> Result<(), Refused> {
        if lhs.is_empty() {
            return Err(Refused::Overlap);
        }
        let span = self.alloc_rhs(rhs);
        if let Some(&rule) = self.by_lhs.get(lhs) {
            self.rhs_spans[rule as usize] = span;
            return Ok(());
        }
        let mut node = 0usize;
        for &x in lhs[1..].iter().rev() {
            let entry = self.nodes[node * self.alphabet + x.to_usize()];
            if entry < 0 {
                return Err(Refused::Overlap);
            }
            if entry == 0 {
                node = usize::MAX;
                break;
            }
            node = entry as usize;
        }
        if node != usize::MAX && self.nodes[node * self.alphabet + lhs[0].to_usize()] != 0 {
            return Err(Refused::Overlap);
        }
        let rule = match self.free_rules.pop() {
            Some(r) => {
                self.rhs_spans[r as usize] = span;
                r
            }
            None => {
                self.rhs_spans.push(span);
                (self.rhs_spans.len() - 1) as u32
            }
        };
        let mut node = 0usize;
        for &x in lhs[1..].iter().rev() {
            let at = node * self.alphabet + x.to_usize();
            if self.nodes[at] == 0 {
                let made = self.new_node();
                self.nodes[at] = made as i32;
            }
            node = self.nodes[at] as usize;
        }
        self.nodes[node * self.alphabet + lhs[0].to_usize()] = -(rule as i32 + 1);
        self.by_lhs.insert(lhs.to_vec(), rule);
        Ok(())
    }

    fn remove(&mut self, lhs: &[T]) -> Result<(), Refused> {
        let rule = self.by_lhs.remove(lhs).ok_or(Refused::Missing)?;
        self.free_rules.push(rule);
        self.rhs_spans[rule as usize] = (0, 0);
        let mut path = vec![0usize];
        for &x in lhs[1..].iter().rev() {
            let node = *path.last().unwrap();
            path.push(self.nodes[node * self.alphabet + x.to_usize()] as usize);
        }
        for (&node, &x) in path.iter().rev().zip(lhs) {
            self.nodes[node * self.alphabet + x.to_usize()] = 0;
            let row = &self.nodes[node * self.alphabet..(node + 1) * self.alphabet];
            if node == 0 || row.iter().any(|&e| e != 0) {
                break;
            }
            self.free.push(node as u32);
        }
        Ok(())
    }

    #[inline(always)]
    fn normal_form_unchecked(&self, word: &[T], after: &[T], out: &mut Vec<T>, todo: &mut Vec<T>) {
        let a = self.alphabet;
        let nodes = self.nodes.as_slice();
        let rhs_arena = self.rhs_arena.as_slice();
        let rhs_spans = self.rhs_spans.as_slice();
        out.clear();
        out.extend_from_slice(after);
        todo.clear();
        let mut wi = 0usize;
        let wlen = word.len();
        if a == 4 {
            loop {
                let x = if let Some(t) = todo.pop() {
                    t
                } else if wi < wlen {
                    let c = unsafe { *word.get_unchecked(wi) };
                    wi += 1;
                    c
                } else {
                    break;
                };
                out.push(x);
                let mut entry = unsafe { *nodes.get_unchecked(x.to_usize()) };
                if entry == 0 {
                    continue;
                }
                let mut i = out.len() - 1;
                loop {
                    if entry < 0 {
                        out.truncate(i);
                        let (off, len) = unsafe { *rhs_spans.get_unchecked((-entry - 1) as usize) };
                        if len != 0 {
                            let s = off as usize;
                            todo.extend_from_slice(unsafe { rhs_arena.get_unchecked(s..s + len as usize) });
                        }
                        break;
                    }
                    if i == 0 {
                        break;
                    }
                    i -= 1;
                    let prev = unsafe { *out.get_unchecked(i) };
                    entry = unsafe { *nodes.get_unchecked(((entry as usize) << 2) | prev.to_usize()) };
                    if entry == 0 {
                        break;
                    }
                }
            }
            return;
        }
        loop {
            let x = if let Some(t) = todo.pop() {
                t
            } else if wi < wlen {
                let c = unsafe { *word.get_unchecked(wi) };
                wi += 1;
                c
            } else {
                break;
            };
            out.push(x);
            let mut entry = unsafe { *nodes.get_unchecked(x.to_usize()) };
            if entry == 0 {
                continue;
            }
            let mut i = out.len() - 1;
            loop {
                if entry < 0 {
                    out.truncate(i);
                    let (off, len) = unsafe { *rhs_spans.get_unchecked((-entry - 1) as usize) };
                    if len != 0 {
                        let s = off as usize;
                        todo.extend_from_slice(unsafe { rhs_arena.get_unchecked(s..s + len as usize) });
                    }
                    break;
                }
                if i == 0 {
                    break;
                }
                i -= 1;
                let prev = unsafe { *out.get_unchecked(i) };
                entry = unsafe { *nodes.get_unchecked(entry as usize * a + prev.to_usize()) };
                if entry == 0 {
                    break;
                }
            }
        }
    }
}

trait KbLetter: Copy + Eq + Ord + std::hash::Hash + Send + Sync + 'static {
    fn from_u32(v: u32) -> Self;
    fn to_u32(self) -> u32;
    fn to_usize(self) -> usize;
    fn xor1(self) -> Self;
}

impl KbLetter for u8 {
    #[inline(always)]
    fn from_u32(v: u32) -> Self { v as u8 }
    #[inline(always)]
    fn to_u32(self) -> u32 { self as u32 }
    #[inline(always)]
    fn to_usize(self) -> usize { self as usize }
    #[inline(always)]
    fn xor1(self) -> Self { self ^ 1 }
}

impl KbLetter for u32 {
    #[inline(always)]
    fn from_u32(v: u32) -> Self { v }
    #[inline(always)]
    fn to_u32(self) -> u32 { self }
    #[inline(always)]
    fn to_usize(self) -> usize { self as usize }
    #[inline(always)]
    fn xor1(self) -> Self { self ^ 1 }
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
    let alpha = 2 * gens;
    for r in rels {
        if !r.iter().all(|&x| (x as usize) < alpha) {
            return Err("nf: Letter".to_string());
        }
    }
    if alpha <= 255 {
        kb_complete_impl::<u8>(gens, rels, max_rules)
    } else {
        kb_complete_impl::<u32>(gens, rels, max_rules)
    }
}

fn kb_complete_impl<T: KbLetter>(
    gens: usize,
    rels: &[Vec<u32>],
    max_rules: usize,
) -> Result<(Vec<(Vec<u32>, Vec<u32>)>, usize), String> {
    use std::collections::VecDeque;

    #[inline]
    fn word_bloom<T: KbLetter>(w: &[T]) -> u64 {
        let mut m = 0u64;
        for &x in w {
            m |= 1u64 << (x.to_u32() & 63);
        }
        for pair in w.windows(2) {
            let h = pair[0].to_u32().wrapping_mul(17).wrapping_add(pair[1].to_u32()).wrapping_add(16);
            m |= 1u64 << (h & 63);
        }
        for tri in w.windows(3) {
            let h = tri[0]
                .to_u32()
                .wrapping_mul(31)
                .wrapping_add(tri[1].to_u32().wrapping_mul(7))
                .wrapping_add(tri[2].to_u32())
                .wrapping_add(29);
            m |= 1u64 << (h & 63);
        }
        m
    }

    struct RuleSlot<T> {
        lhs: Vec<T>,
        rhs: Vec<T>,
        lhs_mask: u64,
        rhs_mask: u64,
        alive: bool,
    }

    let alpha = 2 * gens;
    let mut trie = KbTrie::<T>::new(alpha);
    // Append-only slots preserve exact Python dict insertion order; `alive` marks active rules.
    let mut slots: Vec<RuleSlot<T>> = Vec::new();
    let mut live_ids: Vec<usize> = Vec::new();
    let mut active_count = 0usize;
    let mut peak_rules = 0usize;
    let mut by_first: Vec<Vec<usize>> = vec![Vec::new(); alpha];
    let mut by_last: Vec<Vec<usize>> = vec![Vec::new(); alpha];
    let use_len2 = alpha <= 8;
    let mut by_first2: Vec<Vec<usize>> = if use_len2 { vec![Vec::new(); alpha * alpha] } else { Vec::new() };
    let mut by_last2: Vec<Vec<usize>> = if use_len2 { vec![Vec::new(); alpha * alpha] } else { Vec::new() };
    let mut by_prefix: FxHashMap<u64, Vec<usize>> = FxHashMap::default();
    let mut by_suffix: FxHashMap<u64, Vec<usize>> = FxHashMap::default();

    let add_rule = |lhs: Vec<T>,
                    rhs: Vec<T>,
                    trie: &mut KbTrie<T>,
                    slots: &mut Vec<RuleSlot<T>>,
                    live_ids: &mut Vec<usize>,
                    active_count: &mut usize,
                    by_first: &mut Vec<Vec<usize>>,
                    by_last: &mut Vec<Vec<usize>>,
                    by_first2: &mut Vec<Vec<usize>>,
                    by_last2: &mut Vec<Vec<usize>>,
                    by_prefix: &mut FxHashMap<u64, Vec<usize>>,
                    by_suffix: &mut FxHashMap<u64, Vec<usize>>|
     -> Result<usize, String> {
        trie.set(&lhs, &rhs).map_err(|e| format!("trie set: {e:?}"))?;
        let id = slots.len();
        let l = lhs.len();
        if l >= 2 {
            by_first[lhs[0].to_usize()].push(id);
            by_last[lhs[l - 1].to_usize()].push(id);
        }
        if use_len2 && l >= 3 {
            by_first2[lhs[0].to_usize() * alpha + lhs[1].to_usize()].push(id);
            by_last2[lhs[l - 2].to_usize() * alpha + lhs[l - 1].to_usize()].push(id);
        }
        let min_hash_ov = if use_len2 { 3 } else { 2 };
        if l > min_hash_ov {
            let mut hp: u64 = 0;
            for (idx, &x) in lhs[..l - 1].iter().enumerate() {
                hp = hp.wrapping_mul(KB_HASH_BASE).wrapping_add(x.to_u32() as u64 + 1);
                if idx + 1 >= min_hash_ov {
                    by_prefix.entry(hp).or_default().push(id);
                }
            }
            let mut hs: u64 = 0;
            let mut pow: u64 = 1;
            for (idx, &x) in lhs[1..].iter().rev().enumerate() {
                hs = hs.wrapping_add((x.to_u32() as u64 + 1).wrapping_mul(pow));
                pow = pow.wrapping_mul(KB_HASH_BASE);
                if idx + 1 >= min_hash_ov {
                    by_suffix.entry(hs).or_default().push(id);
                }
            }
        }
        let lhs_mask = word_bloom(&lhs);
        let rhs_mask = word_bloom(&rhs);
        slots.push(RuleSlot { lhs, rhs, lhs_mask, rhs_mask, alive: true });
        live_ids.push(id);
        *active_count += 1;
        Ok(id)
    };

    for l in 0..alpha as u32 {
        let lt = T::from_u32(l);
        add_rule(
            vec![lt, lt.xor1()],
            Vec::new(),
            &mut trie,
            &mut slots,
            &mut live_ids,
            &mut active_count,
            &mut by_first,
            &mut by_last,
            &mut by_first2,
            &mut by_last2,
            &mut by_prefix,
            &mut by_suffix,
        )?;
    }

    // Exact FIFO-per-max_len bucket queue: identical order to Python's min-heap on `(max_len, seq)`
    // with O(1) push and O(1) pop and zero hash-table overhead.
    let mut buckets: Vec<VecDeque<(u32, u16, u32, u16)>> = vec![VecDeque::new(); 32];
    let mut min_bucket = usize::MAX;
    let mut pending_len = 0usize;
    let mut arena: Vec<T> = Vec::with_capacity(8192);

    #[inline(always)]
    fn push_pair<T: KbLetter>(
        u: &[T],
        v: &[T],
        arena: &mut Vec<T>,
        buckets: &mut Vec<VecDeque<(u32, u16, u32, u16)>>,
        min_bucket: &mut usize,
        pending_len: &mut usize,
    ) {
        let u_off = arena.len() as u32;
        arena.extend_from_slice(u);
        let v_off = arena.len() as u32;
        arena.extend_from_slice(v);
        let u_len = u.len() as u16;
        let v_len = v.len() as u16;
        let max_len = u.len().max(v.len());
        if max_len >= buckets.len() {
            buckets.resize_with(max_len + 1, VecDeque::new);
        }
        buckets[max_len].push_back((u_off, u_len, v_off, v_len));
        if max_len < *min_bucket {
            *min_bucket = max_len;
        }
        *pending_len += 1;
    }

    #[inline(always)]
    fn pop_pair(
        buckets: &mut [VecDeque<(u32, u16, u32, u16)>],
        min_bucket: &mut usize,
        pending_len: &mut usize,
    ) -> Option<(u32, u16, u32, u16)> {
        if *pending_len == 0 {
            return None;
        }
        let mut b = *min_bucket;
        while b < buckets.len() {
            if let Some(item) = buckets[b].pop_front() {
                *pending_len -= 1;
                *min_bucket = if buckets[b].is_empty() { b + 1 } else { b };
                return Some(item);
            }
            b += 1;
        }
        *min_bucket = usize::MAX;
        None
    }

    let mut r_tmp: Vec<T> = Vec::new();
    for r in rels {
        r_tmp.clear();
        r_tmp.extend(r.iter().map(|&x| T::from_u32(x)));
        push_pair(&r_tmp, &[], &mut arena, &mut buckets, &mut min_bucket, &mut pending_len);
    }

    #[inline]
    fn contains_subslice<T: PartialEq>(haystack: &[T], needle: &[T]) -> bool {
        let n = needle.len();
        if n == 0 {
            return true;
        }
        if n > haystack.len() {
            return false;
        }
        let first = &needle[0];
        let limit = haystack.len() - n;
        let mut i = 0usize;
        while i <= limit {
            if &haystack[i] == first && &haystack[i..i + n] == needle {
                return true;
            }
            i += 1;
        }
        false
    }

    let mut out1: Vec<T> = Vec::with_capacity(64);
    let mut out2: Vec<T> = Vec::with_capacity(64);
    let mut todo: Vec<T> = Vec::with_capacity(64);
    // Packed `(oid << 17) | (dir << 16) | ov` (dir 0 = lhs+other, 1 = other+lhs).
    let mut matches: Vec<u64> = Vec::new();

    // Persistent scoped worker pool for large critical-pair batches (spawned once per
    // `kb_complete` call instead of per rule, reusing each worker's scratch buffers).
    let pool_threads = if max_rules >= 256 {
        std::thread::available_parallelism()
            .map_or(1, |k| k.get())
            .min(4)
            .max(1)
    } else {
        1
    };

    #[derive(Clone, Copy)]
    struct BatchJob {
        gen: u64,
        shutdown: bool,
        trie: usize,
        slots: usize,
        slots_len: usize,
        matches: usize,
        matches_len: usize,
        new_id: usize,
        lhs_len: usize,
        n_active: usize,
    }
    struct WorkerOut<T> {
        arena: Vec<T>,
        pairs: Vec<(u32, u16, u32, u16)>,
    }

    let n_helpers = pool_threads.saturating_sub(1);
    let job_state = (
        std::sync::Mutex::new(BatchJob {
            gen: 0,
            shutdown: false,
            trie: 0,
            slots: 0,
            slots_len: 0,
            matches: 0,
            matches_len: 0,
            new_id: 0,
            lhs_len: 0,
            n_active: 0,
        }),
        std::sync::Condvar::new(),
    );
    let done_state = (std::sync::Mutex::new(0usize), std::sync::Condvar::new());
    let helper_outs: Vec<std::cell::UnsafeCell<WorkerOut<T>>> = (0..n_helpers)
        .map(|_| {
            std::cell::UnsafeCell::new(WorkerOut {
                arena: Vec::with_capacity(1024),
                pairs: Vec::new(),
            })
        })
        .collect();
    struct SyncOuts<'a, T>(&'a [std::cell::UnsafeCell<WorkerOut<T>>]);
    unsafe impl<T: Send> Sync for SyncOuts<'_, T> {}
    let sync_outs = SyncOuts(&helper_outs);

    let result: Result<(Vec<(Vec<u32>, Vec<u32>)>, usize), String> = std::thread::scope(|scope| {
        for hid in 0..n_helpers {
            let job_ref = &job_state;
            let done_ref = &done_state;
            let outs_ref = &sync_outs;
            scope.spawn(move || {
                let mut o1: Vec<T> = Vec::with_capacity(64);
                let mut o2: Vec<T> = Vec::with_capacity(64);
                let mut td: Vec<T> = Vec::with_capacity(64);
                let mut last_gen = 0u64;
                loop {
                    let job = {
                        let mut guard = job_ref.0.lock().unwrap();
                        while guard.gen == last_gen && !guard.shutdown {
                            guard = job_ref.1.wait(guard).unwrap();
                        }
                        if guard.shutdown {
                            return;
                        }
                        last_gen = guard.gen;
                        *guard
                    };
                    if hid + 1 < job.n_active {
                        let trie_ref = unsafe { &*(job.trie as *const KbTrie<T>) };
                        let slots_ref =
                            unsafe { std::slice::from_raw_parts(job.slots as *const RuleSlot<T>, job.slots_len) };
                        let matches_ref =
                            unsafe { std::slice::from_raw_parts(job.matches as *const u64, job.matches_len) };
                        let chunk = job.matches_len.div_ceil(job.n_active);
                        let start = (hid + 1) * chunk;
                        let end = (start + chunk).min(job.matches_len);
                        let out = unsafe { &mut *outs_ref.0[hid].get() };
                        out.arena.clear();
                        out.pairs.clear();
                        if start < end {
                            let new_lhs = &slots_ref[job.new_id].lhs;
                            let new_rhs = &slots_ref[job.new_id].rhs;
                            let lhs_len = job.lhs_len;
                            for &packed in &matches_ref[start..end] {
                                let oid = (packed >> 17) as usize;
                                let dir = ((packed >> 16) & 1) as u8;
                                let ov = (packed & 0xffff) as usize;
                                if dir == 0 {
                                    let x = &new_lhs[..lhs_len - ov];
                                    let z = &slots_ref[oid].lhs[ov..];
                                    let r_other = &slots_ref[oid].rhs;
                                    trie_ref.normal_form_unchecked(z, new_rhs, &mut o1, &mut td);
                                    if r_other.is_empty() {
                                        if o1.as_slice() != x {
                                            let u_off = out.arena.len() as u32;
                                            out.arena.extend_from_slice(&o1);
                                            let v_off = out.arena.len() as u32;
                                            out.arena.extend_from_slice(x);
                                            out.pairs.push((u_off, o1.len() as u16, v_off, x.len() as u16));
                                        }
                                        continue;
                                    }
                                    trie_ref.normal_form_unchecked(r_other, x, &mut o2, &mut td);
                                } else {
                                    let other_lhs = &slots_ref[oid].lhs;
                                    let x = &other_lhs[..other_lhs.len() - ov];
                                    let z = &new_lhs[ov..];
                                    let r_other = &slots_ref[oid].rhs;
                                    trie_ref.normal_form_unchecked(z, r_other, &mut o1, &mut td);
                                    if new_rhs.is_empty() {
                                        if o1.as_slice() != x {
                                            let u_off = out.arena.len() as u32;
                                            out.arena.extend_from_slice(&o1);
                                            let v_off = out.arena.len() as u32;
                                            out.arena.extend_from_slice(x);
                                            out.pairs.push((u_off, o1.len() as u16, v_off, x.len() as u16));
                                        }
                                        continue;
                                    }
                                    trie_ref.normal_form_unchecked(new_rhs, x, &mut o2, &mut td);
                                }
                                if o1 != o2 {
                                    let u_off = out.arena.len() as u32;
                                    out.arena.extend_from_slice(&o1);
                                    let v_off = out.arena.len() as u32;
                                    out.arena.extend_from_slice(&o2);
                                    out.pairs.push((u_off, o1.len() as u16, v_off, o2.len() as u16));
                                }
                            }
                        }
                    }
                    let mut d = done_ref.0.lock().unwrap();
                    *d += 1;
                    if *d == n_helpers {
                        done_ref.1.notify_one();
                    }
                }
            });
        }

        let mut gen_counter = 0u64;
        let run_res: Result<(), String> = (|| {
            while let Some((u_off, u_len, v_off, v_len)) = pop_pair(&mut buckets, &mut min_bucket, &mut pending_len) {
                if active_count > peak_rules {
                    peak_rules = active_count;
                }
                if active_count > max_rules {
                    return Err("Knuth-Bendix: too many rules".to_string());
                }
                let u = &arena[u_off as usize..u_off as usize + u_len as usize];
                let v = &arena[v_off as usize..v_off as usize + v_len as usize];
                trie.normal_form_unchecked(u, &[], &mut out1, &mut todo);
                trie.normal_form_unchecked(v, &[], &mut out2, &mut todo);
                if out1 == out2 {
                    continue;
                }
                let (lhs, rhs) = if (out1.len(), &out1) > (out2.len(), &out2) {
                    (out1.clone(), out2.clone())
                } else {
                    (out2.clone(), out1.clone())
                };
                let n = lhs.len();
                let new_lhs_mask = word_bloom(&lhs);

                // Interreduce LHS: remove rules strictly longer than lhs containing lhs.
                let mut removed: Vec<(Vec<T>, Vec<T>)> = Vec::new();
                live_ids.retain(|&id| {
                    let slot = &mut slots[id];
                    if slot.lhs.len() > n
                        && (slot.lhs_mask & new_lhs_mask) == new_lhs_mask
                        && contains_subslice(&slot.lhs, &lhs)
                    {
                        let _ = trie.remove(&slot.lhs);
                        slot.alive = false;
                        active_count -= 1;
                        removed.push((std::mem::take(&mut slot.lhs), std::mem::take(&mut slot.rhs)));
                        false
                    } else {
                        true
                    }
                });
                if !removed.is_empty() {
                    for (other_lhs, other_rhs) in removed {
                        push_pair(&other_lhs, &other_rhs, &mut arena, &mut buckets, &mut min_bucket, &mut pending_len);
                    }
                }

                let new_id = add_rule(
                    lhs,
                    rhs,
                    &mut trie,
                    &mut slots,
                    &mut live_ids,
                    &mut active_count,
                    &mut by_first,
                    &mut by_last,
                    &mut by_first2,
                    &mut by_last2,
                    &mut by_prefix,
                    &mut by_suffix,
                )?;
                if active_count > max_rules && pending_len > 0 {
                    return Err("Knuth-Bendix: too many rules".to_string());
                }

                // Interreduce RHS
                for &id in &live_ids {
                    let needs = {
                        let slot = &slots[id];
                        slot.rhs.len() >= n
                            && (slot.rhs_mask & new_lhs_mask) == new_lhs_mask
                            && contains_subslice(&slot.rhs, &slots[new_id].lhs)
                    };
                    if needs {
                        out2.clear();
                        out2.extend_from_slice(&slots[id].rhs);
                        trie.normal_form_unchecked(&out2, &[], &mut out1, &mut todo);
                        trie.set(&slots[id].lhs, &out1)
                            .map_err(|e| format!("trie set: {e:?}"))?;
                        slots[id].rhs.clear();
                        slots[id].rhs.extend_from_slice(&out1);
                        slots[id].rhs_mask = word_bloom(&out1);
                    }
                }

                // Critical pairs with every active rule (both orders), matching Python's exact order.
                matches.clear();
                let lhs_len = slots[new_id].lhs.len();
                if lhs_len >= 2 {
                    let last_ch = slots[new_id].lhs[lhs_len - 1].to_usize();
                    let b1 = &mut by_first[last_ch];
                    let mut dead = 0usize;
                    for &oid in b1.iter() {
                        if slots[oid].alive {
                            matches.push(((oid as u64) << 17) | 1);
                        } else {
                            dead += 1;
                        }
                    }
                    if dead > 4 && dead * 2 >= b1.len() {
                        b1.retain(|&oid| slots[oid].alive);
                    }
                    let first_ch = slots[new_id].lhs[0].to_usize();
                    let b2 = &mut by_last[first_ch];
                    let mut dead = 0usize;
                    for &oid in b2.iter() {
                        if slots[oid].alive {
                            matches.push(((oid as u64) << 17) | (1u64 << 16) | 1);
                        } else {
                            dead += 1;
                        }
                    }
                    if dead > 4 && dead * 2 >= b2.len() {
                        b2.retain(|&oid| slots[oid].alive);
                    }
                }
                if use_len2 && lhs_len >= 3 {
                    let k_suf = slots[new_id].lhs[lhs_len - 2].to_usize() * alpha
                        + slots[new_id].lhs[lhs_len - 1].to_usize();
                    let b1 = &mut by_first2[k_suf];
                    let mut dead = 0usize;
                    for &oid in b1.iter() {
                        if slots[oid].alive {
                            matches.push(((oid as u64) << 17) | 2);
                        } else {
                            dead += 1;
                        }
                    }
                    if dead > 4 && dead * 2 >= b1.len() {
                        b1.retain(|&oid| slots[oid].alive);
                    }
                    let k_pre = slots[new_id].lhs[0].to_usize() * alpha
                        + slots[new_id].lhs[1].to_usize();
                    let b2 = &mut by_last2[k_pre];
                    let mut dead = 0usize;
                    for &oid in b2.iter() {
                        if slots[oid].alive {
                            matches.push(((oid as u64) << 17) | (1u64 << 16) | 2);
                        } else {
                            dead += 1;
                        }
                    }
                    if dead > 4 && dead * 2 >= b2.len() {
                        b2.retain(|&oid| slots[oid].alive);
                    }
                }
                let min_hash_ov = if use_len2 { 3 } else { 2 };
                if lhs_len > min_hash_ov {
                    let mut hp: u64 = 0;
                    let mut hs: u64 = 0;
                    let mut pow: u64 = 1;
                    for ov in 1..lhs_len {
                        hs = hs.wrapping_add(
                            (slots[new_id].lhs[lhs_len - ov].to_u32() as u64 + 1).wrapping_mul(pow),
                        );
                        pow = pow.wrapping_mul(KB_HASH_BASE);
                        hp = hp
                            .wrapping_mul(KB_HASH_BASE)
                            .wrapping_add(slots[new_id].lhs[ov - 1].to_u32() as u64 + 1);
                        if ov < min_hash_ov {
                            continue;
                        }
                        let suf = &slots[new_id].lhs[lhs_len - ov..];
                        if let Some(bucket) = by_prefix.get_mut(&hs) {
                            let mut dead = 0usize;
                            for &oid in bucket.iter() {
                                if !slots[oid].alive {
                                    dead += 1;
                                    continue;
                                }
                                let other_lhs = &slots[oid].lhs;
                                if other_lhs.len() > ov && &other_lhs[..ov] == suf {
                                    matches.push(((oid as u64) << 17) | (ov as u64));
                                }
                            }
                            if dead > 4 && dead * 2 >= bucket.len() {
                                bucket.retain(|&oid| slots[oid].alive);
                            }
                        }
                        let pre = &slots[new_id].lhs[..ov];
                        if let Some(bucket) = by_suffix.get_mut(&hp) {
                            let mut dead = 0usize;
                            for &oid in bucket.iter() {
                                if !slots[oid].alive {
                                    dead += 1;
                                    continue;
                                }
                                let other_lhs = &slots[oid].lhs;
                                let ol = other_lhs.len();
                                if ol > ov && &other_lhs[ol - ov..] == pre {
                                    matches.push(((oid as u64) << 17) | (1u64 << 16) | (ov as u64));
                                }
                            }
                            if dead > 4 && dead * 2 >= bucket.len() {
                                bucket.retain(|&oid| slots[oid].alive);
                            }
                        }
                    }
                }
                matches.sort_unstable();

                let n_matches = matches.len();
                let n_active = if n_helpers > 0 && n_matches >= 256 {
                    pool_threads.min(n_matches / 96).max(1)
                } else {
                    1
                };
                if n_active <= 1 {
                    let new_lhs = &slots[new_id].lhs;
                    let new_rhs = &slots[new_id].rhs;
                    for &packed in &matches {
                        let oid = (packed >> 17) as usize;
                        let dir = ((packed >> 16) & 1) as u8;
                        let ov = (packed & 0xffff) as usize;
                        if dir == 0 {
                            let x = &new_lhs[..lhs_len - ov];
                            let z = &slots[oid].lhs[ov..];
                            let r_other = &slots[oid].rhs;
                            trie.normal_form_unchecked(z, new_rhs, &mut out1, &mut todo);
                            if r_other.is_empty() {
                                if out1.as_slice() != x {
                                    push_pair(&out1, x, &mut arena, &mut buckets, &mut min_bucket, &mut pending_len);
                                }
                                continue;
                            }
                            trie.normal_form_unchecked(r_other, x, &mut out2, &mut todo);
                        } else {
                            let other_lhs = &slots[oid].lhs;
                            let x = &other_lhs[..other_lhs.len() - ov];
                            let z = &new_lhs[ov..];
                            let r_other = &slots[oid].rhs;
                            trie.normal_form_unchecked(z, r_other, &mut out1, &mut todo);
                            if new_rhs.is_empty() {
                                if out1.as_slice() != x {
                                    push_pair(&out1, x, &mut arena, &mut buckets, &mut min_bucket, &mut pending_len);
                                }
                                continue;
                            }
                            trie.normal_form_unchecked(new_rhs, x, &mut out2, &mut todo);
                        }
                        if out1 != out2 {
                            push_pair(&out1, &out2, &mut arena, &mut buckets, &mut min_bucket, &mut pending_len);
                        }
                    }
                } else {
                    *done_state.0.lock().unwrap() = 0;
                    gen_counter += 1;
                    {
                        let mut g = job_state.0.lock().unwrap();
                        g.gen = gen_counter;
                        g.trie = &trie as *const KbTrie<T> as usize;
                        g.slots = slots.as_ptr() as usize;
                        g.slots_len = slots.len();
                        g.matches = matches.as_ptr() as usize;
                        g.matches_len = n_matches;
                        g.new_id = new_id;
                        g.lhs_len = lhs_len;
                        g.n_active = n_active;
                        job_state.1.notify_all();
                    }
                    // Main thread runs chunk 0 directly into pending/arena in exact order.
                    let chunk = n_matches.div_ceil(n_active);
                    let end0 = chunk.min(n_matches);
                    let new_lhs = &slots[new_id].lhs;
                    let new_rhs = &slots[new_id].rhs;
                    for &packed in &matches[..end0] {
                        let oid = (packed >> 17) as usize;
                        let dir = ((packed >> 16) & 1) as u8;
                        let ov = (packed & 0xffff) as usize;
                        if dir == 0 {
                            let x = &new_lhs[..lhs_len - ov];
                            let z = &slots[oid].lhs[ov..];
                            let r_other = &slots[oid].rhs;
                            trie.normal_form_unchecked(z, new_rhs, &mut out1, &mut todo);
                            if r_other.is_empty() {
                                if out1.as_slice() != x {
                                    push_pair(&out1, x, &mut arena, &mut buckets, &mut min_bucket, &mut pending_len);
                                }
                                continue;
                            }
                            trie.normal_form_unchecked(r_other, x, &mut out2, &mut todo);
                        } else {
                            let other_lhs = &slots[oid].lhs;
                            let x = &other_lhs[..other_lhs.len() - ov];
                            let z = &new_lhs[ov..];
                            let r_other = &slots[oid].rhs;
                            trie.normal_form_unchecked(z, r_other, &mut out1, &mut todo);
                            if new_rhs.is_empty() {
                                if out1.as_slice() != x {
                                    push_pair(&out1, x, &mut arena, &mut buckets, &mut min_bucket, &mut pending_len);
                                }
                                continue;
                            }
                            trie.normal_form_unchecked(new_rhs, x, &mut out2, &mut todo);
                        }
                        if out1 != out2 {
                            push_pair(&out1, &out2, &mut arena, &mut buckets, &mut min_bucket, &mut pending_len);
                        }
                    }
                    // Wait for all helper threads to finish before touching trie/slots/helper_outs.
                    {
                        let mut d = done_state.0.lock().unwrap();
                        while *d < n_helpers {
                            d = done_state.1.wait(d).unwrap();
                        }
                    }
                    for hid in 0..(n_active - 1) {
                        let out = unsafe { &*helper_outs[hid].get() };
                        if out.pairs.is_empty() {
                            continue;
                        }
                        let base = arena.len() as u32;
                        arena.extend_from_slice(&out.arena);
                        for &(uo, ul, vo, vl) in &out.pairs {
                            let ml = (ul as usize).max(vl as usize);
                            if ml >= buckets.len() {
                                buckets.resize_with(ml + 1, VecDeque::new);
                            }
                            buckets[ml].push_back((base + uo, ul, base + vo, vl));
                            if ml < min_bucket {
                                min_bucket = ml;
                            }
                            pending_len += 1;
                        }
                    }
                }
            }
            Ok(())
        })();

        if n_helpers > 0 {
            let mut g = job_state.0.lock().unwrap();
            g.shutdown = true;
            job_state.1.notify_all();
        }

        run_res?;
        let out: Vec<(Vec<u32>, Vec<u32>)> = live_ids
            .into_iter()
            .map(|id| {
                (
                    slots[id].lhs.iter().map(|&x| x.to_u32()).collect(),
                    slots[id].rhs.iter().map(|&x| x.to_u32()).collect(),
                )
            })
            .collect();
        Ok((out, peak_rules))
    });
    result
}

/// A conjugation factor `(conjugator_word, table_index, negated)` in a group presentation derivation.
pub type Factor = (Vec<u32>, usize, bool);

/// Result of Tietze elimination (`tools/finite_t0_pi1_certificates.py::simplify`).
pub struct SimplifiedPresentation {
    pub lemma_targets: Vec<Vec<u32>>,
    pub lemma_factors: Vec<Vec<Factor>>,
    pub kept: Vec<usize>,
    pub full: Vec<(usize, Vec<u32>)>,
    pub full_lemma: Vec<(usize, usize)>,
    pub final_rels: Vec<Vec<u32>>,
}

#[inline]
fn push_free(buf: &mut Vec<u32>, x: u32) {
    if buf.last().is_some_and(|&last| last == (x ^ 1)) {
        buf.pop();
    } else {
        buf.push(x);
    }
}

fn free_reduce(w: &[u32]) -> Vec<u32> {
    let mut out = Vec::with_capacity(w.len());
    for &x in w {
        push_free(&mut out, x);
    }
    out
}

fn inv_word(w: &[u32]) -> Vec<u32> {
    w.iter().rev().map(|&x| x ^ 1).collect()
}

fn cyclic_reduce(w: &[u32]) -> (Vec<u32>, Vec<u32>) {
    let r = free_reduce(w);
    let n = r.len();
    let mut k = 0;
    while 2 * k + 1 < n && r[k] == (r[n - 1 - k] ^ 1) {
        k += 1;
    }
    (r[k..n - k].to_vec(), r[..k].to_vec())
}

fn conj_factors(c: &[u32], fs: Vec<Factor>) -> Vec<Factor> {
    fs.into_iter()
        .map(|(conj, src, neg)| {
            let mut buf = Vec::with_capacity(c.len() + conj.len());
            for &x in c {
                push_free(&mut buf, x);
            }
            for &x in &conj {
                push_free(&mut buf, x);
            }
            (buf, src, neg)
        })
        .collect()
}

fn inverse_factors(fs: Vec<Factor>) -> Vec<Factor> {
    fs.into_iter()
        .rev()
        .map(|(c, src, neg)| (c, src, !neg))
        .collect()
}

fn subst_single(w: &[u32], s: usize, e: &[u32], e_inv: &[u32]) -> Vec<u32> {
    let mut out = Vec::with_capacity(w.len());
    for &l in w {
        if (l as usize) / 2 == s {
            let img = if (l & 1) == 0 { e } else { e_inv };
            for &x in img {
                push_free(&mut out, x);
            }
        } else {
            push_free(&mut out, l);
        }
    }
    out
}

fn telescope_single(w: &[u32], s: usize, e: &[u32], e_inv: &[u32], lem: usize) -> Vec<Factor> {
    let mut fs = Vec::new();
    let mut prefix = Vec::with_capacity(w.len());
    for &l in w {
        if (l as usize) / 2 == s {
            if (l & 1) == 0 {
                fs.push((prefix.clone(), lem, false));
                for &x in e {
                    push_free(&mut prefix, x);
                }
            } else {
                let mut c = prefix.clone();
                push_free(&mut c, l);
                fs.push((c, lem, true));
                for &x in e_inv {
                    push_free(&mut prefix, x);
                }
            }
        } else {
            push_free(&mut prefix, l);
        }
    }
    fs
}

fn subst_map(w: &[u32], images: &[Option<Vec<u32>>]) -> Vec<u32> {
    let mut out = Vec::with_capacity(w.len());
    for &l in w {
        let g = (l as usize) / 2;
        if let Some(ref img) = images[g] {
            if (l & 1) == 0 {
                for &x in img {
                    push_free(&mut out, x);
                }
            } else {
                for &x in img.iter().rev() {
                    push_free(&mut out, x ^ 1);
                }
            }
        } else {
            push_free(&mut out, l);
        }
    }
    out
}

fn telescope_map(w: &[u32], images: &[Option<(Vec<u32>, usize)>]) -> Vec<Factor> {
    let mut fs = Vec::new();
    let mut prefix = Vec::with_capacity(w.len());
    for &l in w {
        let g = (l as usize) / 2;
        if let Some((ref img, lem)) = images[g] {
            if (l & 1) == 0 {
                fs.push((prefix.clone(), lem, false));
                for &x in img {
                    push_free(&mut prefix, x);
                }
            } else {
                let mut c = prefix.clone();
                push_free(&mut c, l);
                fs.push((c, lem, true));
                for &x in img.iter().rev() {
                    push_free(&mut prefix, x ^ 1);
                }
            }
        } else {
            push_free(&mut prefix, l);
        }
    }
    fs
}

/// Exact deterministic port of `tools/finite_t0_pi1_certificates.py::simplify`.
pub fn simplify_presentation(gens: usize, rels: &[Vec<u32>]) -> SimplifiedPresentation {
    let nrels = rels.len();
    let mut lemma_targets: Vec<Vec<u32>> = Vec::new();
    let mut lemma_factors: Vec<Vec<Factor>> = Vec::new();

    let add_lemma = |target: Vec<u32>,
                     fs: Vec<Factor>,
                     lt: &mut Vec<Vec<u32>>,
                     lf: &mut Vec<Vec<Factor>>|
     -> usize {
        let idx = nrels + lt.len();
        lt.push(target);
        lf.push(fs);
        idx
    };

    let mut cur: Vec<Option<(Vec<u32>, usize)>> = vec![None; nrels];
    let mut max_once: Vec<Option<usize>> = vec![None; nrels];
    let mut gen_to_keys: Vec<Vec<usize>> = vec![Vec::new(); gens];
    let mut counts = vec![0u32; gens];
    let mut touched_gens: Vec<usize> = Vec::new();

    let compute_once = |w: &[u32], counts: &mut [u32], touched: &mut Vec<usize>| -> Option<usize> {
        touched.clear();
        for &l in w {
            let g = (l as usize) / 2;
            if counts[g] == 0 {
                touched.push(g);
            }
            counts[g] += 1;
        }
        let mut best_g: Option<usize> = None;
        for &g in touched.iter() {
            if counts[g] == 1 {
                best_g = Some(match best_g {
                    Some(prev) => prev.max(g),
                    None => g,
                });
            }
            counts[g] = 0;
        }
        best_g
    };

    for (i, r) in rels.iter().enumerate() {
        let w = free_reduce(r);
        let k = if w != *r {
            add_lemma(w.clone(), vec![(Vec::new(), i, false)], &mut lemma_targets, &mut lemma_factors)
        } else {
            i
        };
        if !w.is_empty() {
            max_once[i] = compute_once(&w, &mut counts, &mut touched_gens);
            for &g in &touched_gens {
                gen_to_keys[g].push(i);
            }
            cur[i] = Some((w, k));
        }
    }

    let mut elim: Vec<Option<(Vec<u32>, usize)>> = vec![None; gens];
    let mut order: Vec<usize> = Vec::new();
    let mut seen_key = vec![0u32; nrels];
    let mut seen_epoch = 0u32;

    loop {
        let mut best: Option<(usize, usize, usize)> = None;
        for key in 0..nrels {
            if let (Some((w, _)), Some(g)) = (&cur[key], max_once[key]) {
                let len = w.len();
                if best.is_none_or(|(blen, _, _)| len < blen) {
                    best = Some((len, key, g));
                    if len == 1 {
                        break;
                    }
                }
            }
        }
        let Some((_, key, s)) = best else { break };
        let (w, k) = cur[key].take().unwrap();
        max_once[key] = None;

        let pos = w.iter().position(|&l| (l as usize) / 2 == s).unwrap();
        let u = &w[..pos];
        let v = &w[pos + 1..];
        let (e, fs) = if (w[pos] & 1) == 0 {
            let mut e_buf = inv_word(u);
            for &x in v.iter().rev() {
                push_free(&mut e_buf, x ^ 1);
            }
            (e_buf, vec![(inv_word(u), k, false)])
        } else {
            let mut e_buf = free_reduce(v);
            for &x in u {
                push_free(&mut e_buf, x);
            }
            (e_buf, vec![(v.to_vec(), k, true)])
        };
        let e_inv = inv_word(&e);
        let mut target = Vec::with_capacity(1 + e_inv.len());
        target.push((2 * s) as u32);
        target.extend_from_slice(&e_inv);
        let word_k: &[u32] = if k >= nrels { &lemma_targets[k - nrels] } else { &rels[k] };
        let lem = if target == word_k {
            k
        } else {
            add_lemma(target, fs, &mut lemma_targets, &mut lemma_factors)
        };
        elim[s] = Some((e.clone(), lem));
        order.push(s);

        seen_epoch += 1;
        let candidates = std::mem::take(&mut gen_to_keys[s]);
        let mut sorted_cands: Vec<usize> = Vec::with_capacity(candidates.len());
        for key2 in candidates {
            if seen_key[key2] != seen_epoch && cur[key2].is_some() {
                seen_key[key2] = seen_epoch;
                sorted_cands.push(key2);
            }
        }
        sorted_cands.sort_unstable();

        for key2 in sorted_cands {
            let (w2, k2) = match cur[key2].as_ref() {
                Some(pair) => (pair.0.clone(), pair.1),
                None => continue,
            };
            if !w2.iter().any(|&l| (l as usize) / 2 == s) {
                continue;
            }
            let new_w = subst_single(&w2, s, &e, &e_inv);
            let mut fs2 = inverse_factors(telescope_single(&w2, s, &e, &e_inv, lem));
            fs2.push((Vec::new(), k2, false));
            let (cr, x) = cyclic_reduce(&new_w);
            if cr.is_empty() {
                cur[key2] = None;
                max_once[key2] = None;
                continue;
            }
            let x_inv = inv_word(&x);
            let fs2 = conj_factors(&x_inv, fs2);
            let new_k = add_lemma(cr.clone(), fs2, &mut lemma_targets, &mut lemma_factors);
            max_once[key2] = compute_once(&cr, &mut counts, &mut touched_gens);
            for &g in &touched_gens {
                gen_to_keys[g].push(key2);
            }
            cur[key2] = Some((cr, new_k));
        }
    }

    let kept: Vec<usize> = (0..gens).filter(|&g| elim[g].is_none()).collect();
    let mut full: Vec<Option<Vec<u32>>> = vec![None; gens];
    for &g in &kept {
        full[g] = Some(vec![(2 * g) as u32]);
    }
    let mut full_images: Vec<Option<Vec<u32>>> = vec![None; gens];
    let mut full_tele: Vec<Option<(Vec<u32>, usize)>> = vec![None; gens];
    let mut full_lemma: Vec<(usize, usize)> = Vec::with_capacity(order.len());

    for &s in order.iter().rev() {
        let (e, lem) = elim[s].as_ref().unwrap();
        let lem = *lem;
        let f = subst_map(e, &full_images);
        let tele = telescope_map(e, &full_tele);
        let fl = if tele.is_empty() {
            lem
        } else {
            let mut tgt = Vec::with_capacity(1 + f.len());
            tgt.push((2 * s) as u32);
            for &x in f.iter().rev() {
                tgt.push(x ^ 1);
            }
            let mut combined = Vec::with_capacity(1 + tele.len());
            combined.push((Vec::new(), lem, false));
            combined.extend(tele);
            add_lemma(tgt, combined, &mut lemma_targets, &mut lemma_factors)
        };
        full[s] = Some(f.clone());
        full_images[s] = Some(f.clone());
        full_tele[s] = Some((f, fl));
        full_lemma.push((s, fl));
    }

    let final_rels: Vec<Vec<u32>> = rels.iter().map(|r| subst_map(r, &full_images)).collect();
    let full_out: Vec<(usize, Vec<u32>)> = (0..gens)
        .filter_map(|g| full[g].clone().map(|w| (g, w)))
        .collect();

    SimplifiedPresentation {
        lemma_targets,
        lemma_factors,
        kept,
        full: full_out,
        full_lemma,
        final_rels,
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
