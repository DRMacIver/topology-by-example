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
