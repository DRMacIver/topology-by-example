//! Todd–Coxeter coset enumeration: the kernel of `tools/finite_t0_reduce.py`'s `todd_coxeter`
//! (the trivial subgroup) and of `tools/finite_t0_rules_groups.py`'s `coset_enumerate` (a
//! subgroup given by generators).
//!
//! The Python references (`todd_coxeter_reference`, `coset_enumerate_reference`) are the HLT
//! strategy with coincidences. This
//! is the same procedure step for step (the same cosets defined in the same order, the same
//! merges), so the table it returns is the reference's, entry for entry; an enumeration of an
//! infinite group runs to its limit of cosets, which takes the reference a second for a few
//! hundred thousand of them.
//!
//! Letters: `2 s` is generator `s` and `2 s + 1` its inverse, so the inverse of `x` is `x ^ 1`.

struct Table {
    letters: usize,
    /// `rows[c * letters + x]`: the coset `c·x`, or -1
    rows: Vec<i32>,
    parent: Vec<u32>,
    limit: usize,
}

struct CosetLimit;

impl Table {
    fn len(&self) -> usize {
        self.parent.len()
    }

    fn at(&self, c: usize, x: usize) -> i32 {
        self.rows[c * self.letters + x]
    }

    fn put(&mut self, c: usize, x: usize, d: i32) {
        self.rows[c * self.letters + x] = d;
    }

    fn find(&mut self, c: usize) -> usize {
        let mut root = c;
        while self.parent[root] as usize != root {
            root = self.parent[root] as usize;
        }
        let mut c = c;
        while self.parent[c] as usize != root {
            let next = self.parent[c] as usize;
            self.parent[c] = root as u32;
            c = next;
        }
        root
    }

    fn new_row(&mut self) -> Result<usize, CosetLimit> {
        let d = self.len();
        if d >= self.limit {
            return Err(CosetLimit);
        }
        self.rows.resize(self.rows.len() + self.letters, -1);
        self.parent.push(d as u32);
        Ok(d)
    }

    fn define(&mut self, c: usize, x: usize) -> Result<(), CosetLimit> {
        let d = self.new_row()?;
        self.put(c, x, d as i32);
        self.put(d, x ^ 1, c as i32);
        Ok(())
    }

    fn merge(&mut self, a: usize, b: usize, queue: &mut Vec<usize>) {
        let (mut a, mut b) = (self.find(a), self.find(b));
        if a == b {
            return;
        }
        if a > b {
            std::mem::swap(&mut a, &mut b);
        }
        self.parent[b] = a as u32;
        queue.push(b);
    }

    fn coincidence(&mut self, a: usize, b: usize) {
        let mut queue = Vec::new();
        self.merge(a, b, &mut queue);
        let mut i = 0;
        while i < queue.len() {
            let e = queue[i];
            i += 1;
            for x in 0..self.letters {
                let f = self.at(e, x);
                if f < 0 {
                    continue;
                }
                let f = f as usize;
                if self.at(f, x ^ 1) == e as i32 {
                    self.put(f, x ^ 1, -1);
                }
                let (e1, f1) = (self.find(e), self.find(f));
                if self.at(e1, x) >= 0 {
                    let other = self.at(e1, x) as usize;
                    self.merge(f1, other, &mut queue);
                } else if self.at(f1, x ^ 1) >= 0 {
                    let other = self.at(f1, x ^ 1) as usize;
                    self.merge(e1, other, &mut queue);
                } else {
                    self.put(e1, x, f1 as i32);
                    self.put(f1, x ^ 1, e1 as i32);
                }
            }
        }
    }

    fn scan_and_fill(&mut self, c: usize, w: &[u32]) -> Result<(), CosetLimit> {
        let (mut f, mut b) = (c, c);
        let (mut i, mut j) = (0isize, w.len() as isize - 1);
        loop {
            let mut stopped = false;
            while i <= j {
                let next = self.at(f, w[i as usize] as usize);
                if next < 0 {
                    stopped = true;
                    break;
                }
                f = next as usize;
                i += 1;
            }
            if !stopped {
                if f != b {
                    self.coincidence(f, b);
                }
                return Ok(());
            }
            stopped = false;
            while j >= i {
                let next = self.at(b, (w[j as usize] ^ 1) as usize);
                if next < 0 {
                    stopped = true;
                    break;
                }
                b = next as usize;
                j -= 1;
            }
            if !stopped {
                self.coincidence(f, b);
                return Ok(());
            }
            let x = w[i as usize] as usize;
            if i == j {
                self.put(f, x, b as i32);
                self.put(b, x ^ 1, f as i32);
                return Ok(());
            }
            let d = self.new_row()?;
            self.put(d, x ^ 1, f as i32);
            self.put(f, x, d as i32);
        }
    }
}

/// The coset table of the trivial subgroup of ⟨`gens` generators | `rels`⟩: the live cosets
/// renumbered from 0, row `c` holding `c·x` for each letter `x`. `Ok(None)` past `limit` cosets
/// (or if the table found is not a permutation action in which every relator acts trivially);
/// `Err` if a letter of a relator is not below `2 gens`.
pub fn todd_coxeter(gens: usize, rels: &[Vec<u32>], limit: usize) -> Result<Option<Vec<Vec<u32>>>, ()> {
    coset_table(gens, rels, &[], limit)
}

/// The same for the cosets of the subgroup generated by the words `subgens`, which are scanned
/// at coset 0 first (`finite_t0_rules_groups.coset_enumerate`); the table is also checked to
/// have every one of them fix coset 0.
pub fn coset_table(
    gens: usize,
    rels: &[Vec<u32>],
    subgens: &[Vec<u32>],
    limit: usize,
) -> Result<Option<Vec<Vec<u32>>>, ()> {
    let letters = 2 * gens;
    if rels.iter().chain(subgens).flatten().any(|&x| x as usize >= letters) {
        return Err(());
    }
    let rels: Vec<&Vec<u32>> = rels.iter().filter(|w| !w.is_empty()).collect();
    let mut t = Table { letters, rows: vec![-1; letters], parent: vec![0], limit };
    for w in subgens {
        if !w.is_empty() && t.scan_and_fill(0, w).is_err() {
            return Ok(None);
        }
    }
    let mut c = 0;
    while c < t.len() {
        // (c is live exactly while it is its own parent)
        for w in &rels {
            if t.parent[c] as usize != c {
                break;
            }
            if t.scan_and_fill(c, w).is_err() {
                return Ok(None);
            }
        }
        if t.parent[c] as usize == c {
            for x in 0..letters {
                if t.at(c, x) < 0 && t.define(c, x).is_err() {
                    return Ok(None);
                }
            }
        }
        c += 1;
    }
    let n = t.len();
    let live: Vec<usize> = (0..n).filter(|&c| t.find(c) == c).collect();
    let mut index = vec![u32::MAX; n];
    for (i, &c) in live.iter().enumerate() {
        index[c] = i as u32;
    }
    let mut out = Vec::with_capacity(live.len());
    for &c in &live {
        let mut row = Vec::with_capacity(letters);
        for x in 0..letters {
            let entry = t.at(c, x);
            // (the reference reads an empty entry, -1, as the last coset: Python's index -1)
            let target = if entry < 0 { n - 1 } else { entry as usize };
            row.push(index[t.find(target)]);
        }
        out.push(row);
    }
    // Check: a permutation action in which every relator acts trivially.
    for c in 0..out.len() {
        for w in &rels {
            let mut d = c;
            for &x in w.iter() {
                d = out[d][x as usize] as usize;
            }
            if d != c {
                return Ok(None);
            }
        }
    }
    for w in subgens {
        let mut d = 0;
        for &x in w.iter() {
            d = out[d][x as usize] as usize;
        }
        if d != 0 {
            return Ok(None);
        }
    }
    Ok(Some(out))
}

/// Generate all permutations of `0..k` in exact Python `itertools.permutations` lexicographic order.
fn all_permutations(k: usize) -> Vec<Vec<u8>> {
    let mut cur: Vec<u8> = (0..k as u8).collect();
    let mut out = Vec::new();
    loop {
        out.push(cur.clone());
        // Next lexicographic permutation
        if k < 2 {
            break;
        }
        let mut i = k - 2;
        while cur[i] >= cur[i + 1] {
            if i == 0 {
                return out;
            }
            i -= 1;
        }
        let mut j = k - 1;
        while cur[j] <= cur[i] {
            j -= 1;
        }
        cur.swap(i, j);
        cur[i + 1..].reverse();
    }
    out
}

fn invert_perm(p: &[u8]) -> Vec<u8> {
    let mut inv = vec![0u8; p.len()];
    for (i, &v) in p.iter().enumerate() {
        inv[v as usize] = i as u8;
    }
    inv
}

fn cycle_type(p: &[u8]) -> Vec<u8> {
    let k = p.len();
    let mut seen = 0u64;
    let mut cyc = Vec::new();
    for i in 0..k {
        if (seen >> i) & 1 == 0 {
            let mut j = i;
            let mut len = 0u8;
            while (seen >> j) & 1 == 0 {
                seen |= 1u64 << j;
                j = p[j] as usize;
                len += 1;
            }
            cyc.push(len);
        }
    }
    cyc.sort_unstable();
    cyc
}

/// Exhaustive search for transitive homomorphisms `G -> S_k` over `degrees` up to `max_checks`
/// checks (exact port of the exhaustive loop in `tools/finite_t0_rules_finite.py::transitive_reps`).
pub fn transitive_reps(
    gens: usize,
    rels: &[Vec<u32>],
    degrees: &[usize],
    max_checks: usize,
) -> Vec<Vec<Vec<u8>>> {
    if gens == 0 {
        return Vec::new();
    }
    let mut found: Vec<Vec<Vec<u8>>> = Vec::new();
    let mut checks = 0usize;

    for &k in degrees {
        if k == 0 || k > 12 {
            continue;
        }
        let group = all_permutations(k);
        let invs: Vec<Vec<u8>> = group.iter().map(|p| invert_perm(p)).collect();
        let mut seen_cyc: rustc_hash::FxHashSet<Vec<u8>> = rustc_hash::FxHashSet::default();
        let mut first_indices: Vec<usize> = Vec::new();
        for (idx, p) in group.iter().enumerate() {
            if seen_cyc.insert(cycle_type(p)) {
                first_indices.push(idx);
            }
        }
        let g_len = group.len();
        let full_mask = (1u64 << k) - 1;
        let mut choice = vec![0usize; gens];
        let mut fi = 0usize;
        let mut perms_ref: Vec<&[u8]> = vec![&[]; 2 * gens];

        while fi < first_indices.len() {
            choice[0] = first_indices[fi];
            // Iterate choice[1..gens] over 0..g_len in lexicographic product order.
            for c in choice.iter_mut().skip(1) {
                *c = 0;
            }
            loop {
                checks += 1;
                if checks > max_checks {
                    return found;
                }
                for g in 0..gens {
                    let idx = choice[g];
                    perms_ref[2 * g] = &group[idx];
                    perms_ref[2 * g + 1] = &invs[idx];
                }
                let mut rels_ok = true;
                'rel_check: for w in rels {
                    for start in 0..k {
                        let mut cur = start;
                        for &letter in w {
                            cur = perms_ref[letter as usize][cur] as usize;
                        }
                        if cur != start {
                            rels_ok = false;
                            break 'rel_check;
                        }
                    }
                }
                if rels_ok {
                    // Check transitivity from 0 using bitmask BFS.
                    let mut seen = 1u64;
                    let mut frontier = 1u64;
                    while frontier != 0 && seen != full_mask {
                        let mut next = 0u64;
                        let mut f = frontier;
                        while f != 0 {
                            let i = f.trailing_zeros() as usize;
                            f &= f - 1;
                            for p in &perms_ref {
                                let dst = p[i] as usize;
                                let bit = 1u64 << dst;
                                if (seen & bit) == 0 {
                                    seen |= bit;
                                    next |= bit;
                                }
                            }
                        }
                        frontier = next;
                    }
                    if seen == full_mask {
                        found.push(perms_ref.iter().map(|s| s.to_vec()).collect());
                    }
                }
                // Increment odometer on choice[1..gens]
                let mut pos = gens - 1;
                let mut carried = true;
                while pos >= 1 {
                    choice[pos] += 1;
                    if choice[pos] < g_len {
                        carried = false;
                        break;
                    }
                    choice[pos] = 0;
                    pos -= 1;
                }
                if carried {
                    break;
                }
            }
            fi += 1;
        }
    }
    found
}

/// Random transitive permutation representations into `S_k` for `k in degrees`
/// (`tools/finite_t0_rules_finite.py::transitive_reps` random phase).
pub fn random_transitive_reps(
    gens: usize,
    rels: &[Vec<u32>],
    degrees: &[usize],
    tries: usize,
    seed: u64,
) -> Vec<Vec<Vec<u8>>> {
    if gens == 0 || degrees.is_empty() || tries == 0 {
        return Vec::new();
    }
    let mut state = if seed == 0 { 0x9e37_79b9_7f4a_7c15u64 } else { seed };
    let mut next_u64 = || -> u64 {
        state ^= state << 13;
        state ^= state >> 7;
        state ^= state << 17;
        state
    };
    let mut found = Vec::new();
    let max_k = degrees.iter().copied().max().unwrap_or(0);
    let mut perms: Vec<Vec<u8>> = (0..2 * gens).map(|_| vec![0u8; max_k]).collect();
    for _ in 0..tries {
        let k = degrees[(next_u64() as usize) % degrees.len()];
        if k == 0 || k > 64 {
            continue;
        }
        for g in 0..gens {
            let p = &mut perms[2 * g];
            for i in 0..k {
                p[i] = i as u8;
            }
            for i in (1..k).rev() {
                let j = (next_u64() as usize) % (i + 1);
                p.swap(i, j);
            }
            // Compute inverse in perms[2*g + 1]
            let (lo, hi) = perms.split_at_mut(2 * g + 1);
            let fwd = &lo[2 * g];
            let inv = &mut hi[0];
            for i in 0..k {
                inv[fwd[i] as usize] = i as u8;
            }
        }
        let mut ok = true;
        'rel: for w in rels {
            for start in 0..k {
                let mut cur = start;
                for &letter in w {
                    cur = perms[letter as usize][cur] as usize;
                }
                if cur != start {
                    ok = false;
                    break 'rel;
                }
            }
        }
        if !ok {
            continue;
        }
        let full_mask: u64 = if k == 64 { !0u64 } else { (1u64 << k) - 1 };
        let mut seen = 1u64;
        let mut frontier = 1u64;
        while frontier != 0 && seen != full_mask {
            let mut next = 0u64;
            let mut f = frontier;
            while f != 0 {
                let i = f.trailing_zeros() as usize;
                f &= f - 1;
                for p in &perms {
                    let dst = p[i] as usize;
                    let bit = 1u64 << dst;
                    if (seen & bit) == 0 {
                        seen |= bit;
                        next |= bit;
                    }
                }
            }
            frontier = next;
        }
        if seen == full_mask {
            found.push(perms.iter().map(|p| p[..k].to_vec()).collect());
        }
    }
    found
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn small_groups() {
        // a = 0, A = 1, b = 2, B = 3
        assert_eq!(todd_coxeter(1, &[vec![0; 5]], 3000).unwrap().unwrap().len(), 5);
        let s3 = vec![vec![0, 0], vec![2, 2, 2], vec![0, 2, 0, 2]];
        assert_eq!(todd_coxeter(2, &s3, 3000).unwrap().unwrap().len(), 6);
        let quaternion = vec![vec![0, 0, 0, 0], vec![0, 0, 3, 3], vec![0, 2, 0, 3]];
        assert_eq!(todd_coxeter(2, &quaternion, 3000).unwrap().unwrap().len(), 8);
        assert_eq!(todd_coxeter(2, &[vec![0, 2, 1, 3]], 500).unwrap(), None);
        assert_eq!(todd_coxeter(0, &[], 10).unwrap(), Some(vec![vec![]]));
        assert!(todd_coxeter(1, &[vec![2]], 10).is_err());
        // the cosets of ⟨a⟩ in S3, and of a subgroup of finite index in Z²
        assert_eq!(coset_table(2, &s3, &[vec![0]], 100).unwrap().unwrap().len(), 3);
        let z2 = vec![vec![0, 2, 1, 3]];
        assert_eq!(coset_table(2, &z2, &[vec![0], vec![2, 2, 2]], 100).unwrap().unwrap().len(), 3);
        assert_eq!(coset_table(2, &z2, &[vec![0]], 100).unwrap(), None);
    }
}
