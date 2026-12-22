//! Fast bitset kernels for finite T₀ posets (`tools/gen_finite_t0_witnesses.py`,
//! `tools/finite_t0_certificates.py`, `tools/finite_poset_search.py`):
//!
//! - `dismantle`: beat-point dismantling in label order (`gen_finite_t0_witnesses.dismantle`)
//! - `propagate`: domain propagation (`finite_t0_certificates.propagate`: `narrow` + `strict_step`)
//! - `automorphism_group_bounded` / `find_fixed_point_free_aut`: MRV backtracking over order
//!   automorphisms (`finite_poset_search.automorphism_group`, `automorphisms(..., fixed_point_free=True)`)
//!
//! Bitsets are passed as little-endian `u64` word arrays of length `w = (n + 63) / 64`,
//! representing arbitrary-size posets without Python big-int overhead.

use rustc_hash::{FxHashMap, FxHashSet};

#[inline]
fn words_for(n: usize) -> usize {
    n.div_ceil(64)
}

#[inline]
fn set_bit(bs: &mut [u64], i: usize) {
    bs[i >> 6] |= 1u64 << (i & 63);
}

#[inline]
fn clear_bit(bs: &mut [u64], i: usize) {
    bs[i >> 6] &= !(1u64 << (i & 63));
}

#[inline]
fn popcount(bs: &[u64]) -> usize {
    bs.iter().map(|w| w.count_ones() as usize).sum()
}

#[inline]
fn is_zero(bs: &[u64]) -> bool {
    bs.iter().all(|&w| w == 0)
}

#[inline]
fn single_bit(bs: &[u64]) -> Option<usize> {
    let mut found: Option<usize> = None;
    for (wi, &word) in bs.iter().enumerate() {
        if word == 0 {
            continue;
        }
        if (word & (word - 1)) != 0 || found.is_some() {
            return None;
        }
        found = Some((wi << 6) + word.trailing_zeros() as usize);
    }
    found
}

#[inline]
fn is_subset_of(sub: &[u64], sup: &[u64]) -> bool {
    sub.iter().zip(sup.iter()).all(|(&a, &b)| (a & b) == a)
}

/// Remove beat points in label order until none remain (exact port of
/// `gen_finite_t0_witnesses.dismantle`).
///
/// `downs` has length `n * w`, where row `i` is `&downs[i*w..(i+1)*w]`.
/// Returns `(steps, remaining_mask_words)`.
pub fn dismantle(n: usize, downs: &[u64]) -> (Vec<(usize, usize)>, Vec<u64>) {
    let w = words_for(n);
    if n == 0 || w == 0 {
        return (Vec::new(), Vec::new());
    }
    // Build ups
    let mut ups = vec![0u64; n * w];
    for j in 0..n {
        let row = &downs[j * w..(j + 1) * w];
        for (wi, &word_in) in row.iter().enumerate() {
            let mut bits = word_in;
            while bits != 0 {
                let tz = bits.trailing_zeros() as usize;
                bits &= bits - 1;
                let i = (wi << 6) + tz;
                set_bit(&mut ups[i * w..(i + 1) * w], j);
            }
        }
    }
    let mut s = vec![!0u64; w];
    let rem = n & 63;
    if rem != 0 {
        s[w - 1] = (1u64 << rem) - 1;
    }

    let mut steps: Vec<(usize, usize)> = Vec::new();
    let mut side = vec![0u64; w];
    let mut others = vec![0u64; w];

    loop {
        let mut removed = false;
        'outer: for wi in 0..w {
            let mut left = s[wi];
            while left != 0 {
                let tz = left.trailing_zeros() as usize;
                left &= left - 1;
                let x = (wi << 6) + tz;
                others.copy_from_slice(&s);
                clear_bit(&mut others, x);

                let mut found_y: Option<usize> = None;
                for rows in [downs, &ups[..]] {
                    let rx = &rows[x * w..(x + 1) * w];
                    let mut any = false;
                    for k in 0..w {
                        let v = rx[k] & others[k];
                        side[k] = v;
                        any |= v != 0;
                    }
                    if !any {
                        continue;
                    }
                    'side_scan: for swi in 0..w {
                        let mut rest = side[swi];
                        while rest != 0 {
                            let stz = rest.trailing_zeros() as usize;
                            rest &= rest - 1;
                            let y = (swi << 6) + stz;
                            if is_subset_of(&side, &rows[y * w..(y + 1) * w]) {
                                found_y = Some(y);
                                break 'side_scan;
                            }
                        }
                    }
                    if found_y.is_some() {
                        break;
                    }
                }
                if let Some(y) = found_y {
                    steps.push((x, y));
                    s.copy_from_slice(&others);
                    removed = true;
                    break 'outer;
                }
            }
        }
        if !removed {
            return (steps, s);
        }
    }
}

#[inline]
fn or_blocks(masks: &[u64], s: &[u64], w: usize, out: &mut [u64]) {
    out.fill(0);
    for (wi, &word_in) in s.iter().enumerate() {
        let mut bits = word_in;
        while bits != 0 {
            let tz = bits.trailing_zeros() as usize;
            bits &= bits - 1;
            let v = (wi << 6) + tz;
            let row = &masks[v * w..(v + 1) * w];
            for k in 0..w {
                out[k] |= row[k];
            }
        }
    }
}

fn narrow_into(
    n: usize,
    w: usize,
    full: &[u64],
    d: &[u64],
    closures: &[u64],
    pairs: &[u64],
    close_inv: &mut [u64],
    out: &mut [u64],
    tmp: &mut [u64],
) {
    // close_inv[x] = full ^ or_blocks(closures, d[x])
    for x in 0..n {
        let dst = &mut close_inv[x * w..(x + 1) * w];
        or_blocks(closures, &d[x * w..(x + 1) * w], w, dst);
        for k in 0..w {
            dst[k] ^= full[k];
        }
    }
    for y in 0..n {
        or_blocks(close_inv, &pairs[y * w..(y + 1) * w], w, tmp);
        let dy = &d[y * w..(y + 1) * w];
        let oy = &mut out[y * w..(y + 1) * w];
        for k in 0..w {
            oy[k] = dy[k] & !tmp[k];
        }
    }
}

fn strict_step_into(
    n: usize,
    w: usize,
    full: &[u64],
    downs: &[u64],
    ups: &[u64],
    d: &[u64],
    out: &mut [u64],
    singles: &mut Vec<(usize, usize)>,
    rem: &mut [u64],
) {
    singles.clear();
    for x in 0..n {
        if let Some(v) = single_bit(&d[x * w..(x + 1) * w]) {
            singles.push((x, v));
        }
    }
    for y in 0..n {
        rem.fill(0);
        let dy_down = &downs[y * w..(y + 1) * w];
        let dy_up = &ups[y * w..(y + 1) * w];
        for &(x, vx) in singles.iter() {
            if x != y {
                set_bit(rem, vx);
            }
            let comp_word = (dy_down[x >> 6] | dy_up[x >> 6]) ^ full[x >> 6];
            if (comp_word >> (x & 63)) & 1 != 0 {
                let ux = &ups[vx * w..(vx + 1) * w];
                let dx = &downs[vx * w..(vx + 1) * w];
                for k in 0..w {
                    rem[k] |= ux[k] | dx[k];
                }
            }
        }
        let dy = &d[y * w..(y + 1) * w];
        let oy = &mut out[y * w..(y + 1) * w];
        for k in 0..w {
            oy[k] = dy[k] & !rem[k];
        }
    }
}

/// Exact port of `finite_t0_certificates.propagate` (when `stop` is default `False` or empty-check).
/// Returns `(domains_flat, sweeps, ops)`.
pub fn propagate(
    n: usize,
    downs: &[u64],
    ups: &[u64],
    domains_in: &[u64],
    strict: bool,
    fuel: usize,
    stop_on_empty: bool,
) -> (Vec<u64>, usize, usize) {
    let w = words_for(n);
    if n == 0 || w == 0 {
        return (Vec::new(), 0, 0);
    }
    let mut full = vec![!0u64; w];
    let rem_bits = n & 63;
    if rem_bits != 0 {
        full[w - 1] = (1u64 << rem_bits) - 1;
    }

    let mut cur = domains_in.to_vec();
    let mut buf1 = vec![0u64; n * w];
    let mut buf2 = vec![0u64; n * w];
    let mut buf3 = vec![0u64; n * w];
    let mut close_inv = vec![0u64; n * w];
    let mut tmp = vec![0u64; w];
    let mut singles: Vec<(usize, usize)> = Vec::with_capacity(n);

    let sweep_ops = (if strict { 7 } else { 4 }) * (n.div_ceil(4)) * 4 * 6
        + (if strict { 8 * n } else { 0 });
    let mut sweeps = 0usize;
    let mut ops = 0usize;

    for _ in 0..fuel {
        if stop_on_empty && (0..n).any(|i| is_zero(&cur[i * w..(i + 1) * w])) {
            return (cur, sweeps, ops);
        }
        sweeps += 1;
        ops += sweep_ops;
        narrow_into(n, w, &full, &cur, ups, downs, &mut close_inv, &mut buf1, &mut tmp);
        narrow_into(n, w, &full, &buf1, downs, ups, &mut close_inv, &mut buf2, &mut tmp);
        let next = if strict {
            strict_step_into(n, w, &full, downs, ups, &buf2, &mut buf3, &mut singles, &mut tmp);
            &buf3
        } else {
            &buf2
        };
        ops += 1;
        if next.as_slice() == cur.as_slice() {
            return (cur, sweeps, ops);
        }
        cur.copy_from_slice(next);
    }
    (cur, sweeps, ops)
}

/// Outcome of bounded automorphism group check (`finite_poset_search.automorphism_group`).
#[derive(Debug, PartialEq, Eq)]
pub enum AutGroupOutcome {
    Rigid,
    Abelian,
    NonAbelian(Vec<usize>, Vec<usize>),
    LimitReached,
}

struct AutCtx<'a> {
    n: usize,
    w: usize,
    downs: &'a [u64],
    ups: &'a [u64],
    unrelated: Vec<u64>,
    image: Vec<usize>,
    steps: usize,
    limit: usize,
}

impl<'a> AutCtx<'a> {
    fn new(n: usize, downs: &'a [u64], ups: &'a [u64], limit: usize) -> Self {
        let w = words_for(n);
        let mut full = vec![!0u64; w];
        let rem = n & 63;
        if rem != 0 {
            full[w - 1] = (1u64 << rem) - 1;
        }
        let mut unrelated = vec![0u64; n * w];
        for i in 0..n {
            for k in 0..w {
                unrelated[i * w + k] = full[k] ^ (downs[i * w + k] | ups[i * w + k]);
            }
        }
        Self {
            n,
            w,
            downs,
            ups,
            unrelated,
            image: vec![0; n],
            steps: 0,
            limit,
        }
    }

    fn extend<F>(&mut self, choices: &[u64], pending: &[u64], on_aut: &mut F) -> Result<bool, ()>
    where
        F: FnMut(&[usize]) -> Result<bool, ()>,
    {
        if self.limit > 0 {
            self.steps += 1;
            if self.steps > self.limit {
                return Err(());
            }
        }
        if is_zero(pending) {
            return on_aut(&self.image);
        }
        let w = self.w;
        // Pick first pending point with fewest choices (MRV).
        let mut point = 0usize;
        let mut fewest = self.n + 1;
        for (wi, &word_in) in pending.iter().enumerate() {
            let mut left = word_in;
            while left != 0 {
                let tz = left.trailing_zeros() as usize;
                left &= left - 1;
                let i = (wi << 6) + tz;
                let cnt = popcount(&choices[i * w..(i + 1) * w]);
                if cnt < fewest {
                    point = i;
                    fewest = cnt;
                    if cnt == 0 {
                        return Ok(false);
                    }
                }
            }
        }
        let mut rest = pending.to_vec();
        clear_bit(&mut rest, point);

        // Classify pending points relative to `point`: 0 = below, 1 = above, 2 = unrelated.
        let mut others: Vec<(usize, u8)> = Vec::new();
        let dp = &self.downs[point * w..(point + 1) * w];
        let up = &self.ups[point * w..(point + 1) * w];
        for (wi, &word_in) in rest.iter().enumerate() {
            let mut left = word_in;
            while left != 0 {
                let tz = left.trailing_zeros() as usize;
                left &= left - 1;
                let i = (wi << 6) + tz;
                let rel = if (dp[wi] >> tz) & 1 != 0 {
                    0
                } else if (up[wi] >> tz) & 1 != 0 {
                    1
                } else {
                    2
                };
                others.push((i, rel));
            }
        }

        let mut restricted = vec![0u64; self.n * w];
        let mut allowed_buf = [vec![0u64; w], vec![0u64; w], vec![0u64; w]];
        let choice_pt = &choices[point * w..(point + 1) * w];

        for (wi, &word_in) in choice_pt.iter().enumerate() {
            let mut left = word_in;
            while left != 0 {
                let tz = left.trailing_zeros() as usize;
                left &= left - 1;
                let target = (wi << 6) + tz;
                self.image[point] = target;

                let dt = &self.downs[target * w..(target + 1) * w];
                let ut = &self.ups[target * w..(target + 1) * w];
                let nt = &self.unrelated[target * w..(target + 1) * w];
                allowed_buf[0].copy_from_slice(dt);
                clear_bit(&mut allowed_buf[0], target);
                allowed_buf[1].copy_from_slice(ut);
                clear_bit(&mut allowed_buf[1], target);
                allowed_buf[2].copy_from_slice(nt);
                clear_bit(&mut allowed_buf[2], target);

                restricted.copy_from_slice(choices);
                let mut dead = false;
                for &(other, rel) in &others {
                    let row = &mut restricted[other * w..(other + 1) * w];
                    let al = &allowed_buf[rel as usize];
                    let mut any = false;
                    for k in 0..w {
                        row[k] &= al[k];
                        any |= row[k] != 0;
                    }
                    if !any {
                        dead = true;
                        break;
                    }
                }
                if !dead && self.extend(&restricted, &rest, on_aut)? {
                    return Ok(true);
                }
            }
        }
        Ok(false)
    }
}

/// Exact port of `finite_poset_search.automorphism_group` with optional step limit (0 = unlimited).
pub fn automorphism_group_bounded(
    n: usize,
    downs: &[u64],
    ups: &[u64],
    init_domains: &[u64],
    limit: usize,
) -> AutGroupOutcome {
    let w = words_for(n);
    if n == 0 || w == 0 {
        return AutGroupOutcome::Rigid;
    }
    let mut full = vec![!0u64; w];
    let rem = n & 63;
    if rem != 0 {
        full[w - 1] = (1u64 << rem) - 1;
    }
    let mut ctx = AutCtx::new(n, downs, ups, limit);
    let identity: Vec<usize> = (0..n).collect();
    let mut generators: Vec<Vec<usize>> = Vec::new();
    let mut subgroup: FxHashSet<Vec<usize>> = FxHashSet::default();
    subgroup.insert(identity);
    let mut pair_found: Option<(Vec<usize>, Vec<usize>)> = None;

    let res = ctx.extend(init_domains, &full, &mut |perm| {
        if subgroup.contains(perm) {
            return Ok(false);
        }
        for g in &generators {
            if (0..n).any(|i| perm[g[i]] != g[perm[i]]) {
                pair_found = Some((g.clone(), perm.to_vec()));
                return Ok(true);
            }
        }
        let perm_vec = perm.to_vec();
        generators.push(perm_vec.clone());
        let mut layers: Vec<Vec<usize>> = subgroup.iter().cloned().collect();
        while !layers.is_empty() {
            let mut next_layer = Vec::new();
            for member in &layers {
                let composed: Vec<usize> = member.iter().map(|&j| perm_vec[j]).collect();
                if subgroup.insert(composed.clone()) {
                    next_layer.push(composed);
                }
            }
            layers = next_layer;
        }
        Ok(false)
    });
    if res.is_err() {
        return AutGroupOutcome::LimitReached;
    }
    if let Some((g, p)) = pair_found {
        return AutGroupOutcome::NonAbelian(g, p);
    }
    if generators.is_empty() {
        AutGroupOutcome::Rigid
    } else {
        AutGroupOutcome::Abelian
    }
}

/// Find the first automorphism matching `init_domains` (used for `fixed_point_free=True`).
pub fn find_first_automorphism(
    n: usize,
    downs: &[u64],
    ups: &[u64],
    init_domains: &[u64],
) -> Option<Vec<usize>> {
    let w = words_for(n);
    if n == 0 || w == 0 {
        return Some(Vec::new());
    }
    let mut full = vec![!0u64; w];
    let rem = n & 63;
    if rem != 0 {
        full[w - 1] = (1u64 << rem) - 1;
    }
    let mut ctx = AutCtx::new(n, downs, ups, 0);
    let mut found: Option<Vec<usize>> = None;
    let _ = ctx.extend(init_domains, &full, &mut |perm| {
        found = Some(perm.to_vec());
        Ok(true)
    });
    found
}

/// Euler characteristic of the order complex (alternating count of chains).
pub fn euler_characteristic(n: usize, downs: &[u64]) -> i64 {
    let w = words_for(n);
    if n == 0 || w == 0 {
        return 0;
    }
    let mut below: Vec<Vec<usize>> = Vec::with_capacity(n);
    for x in 0..n {
        let mut pts = Vec::new();
        let row = &downs[x * w..(x + 1) * w];
        for wi in 0..w {
            let mut word = row[wi];
            if wi == (x >> 6) {
                word &= !(1u64 << (x & 63));
            }
            while word != 0 {
                pts.push((wi << 6) + word.trailing_zeros() as usize);
                word &= word - 1;
            }
        }
        below.push(pts);
    }
    let mut total: i64 = 0;
    let mut counts: Vec<i64> = vec![1; n];
    let mut next: Vec<i64> = vec![0; n];
    let mut sign: i64 = 1;
    loop {
        let mut sum: i64 = 0;
        let mut any = false;
        for &c in &counts {
            if c != 0 {
                any = true;
                sum += c;
            }
        }
        if !any {
            break;
        }
        total += sign * sum;
        for (x, ys) in below.iter().enumerate() {
            let mut acc: i64 = 0;
            for &y in ys {
                acc += counts[y];
            }
            next[x] = acc;
        }
        std::mem::swap(&mut counts, &mut next);
        sign = -sign;
    }
    total
}

/// Diagonalize an integer matrix by unimodular Euclidean operations over ℤ (`finite_poset_search.boundary_rank_and_torsion`).
/// Nonzero diagonal entries after unimodular Euclidean row and column operations
/// (exact port of `tools/finite_poset_constructions.py::_diagonal`).
/// Returns `None` if any arithmetic overflows `i128` (caller falls back to Python bigints).
pub fn smith_diagonal(
    mut mat: Vec<i128>,
    height: usize,
    width: usize,
) -> Option<Vec<i128>> {
    let mut diag = Vec::new();
    let mut rank = 0usize;
    let limit = height.min(width);
    while rank < limit {
        let mut pivot: Option<(usize, usize)> = None;
        'find: for i in rank..height {
            let base = i * width;
            for j in rank..width {
                if mat[base + j] != 0 {
                    pivot = Some((i, j));
                    break 'find;
                }
            }
        }
        let Some((pi, pj)) = pivot else {
            break;
        };
        if pi != rank {
            for col in 0..width {
                mat.swap(rank * width + col, pi * width + col);
            }
        }
        if pj != rank {
            for row in 0..height {
                mat.swap(row * width + rank, row * width + pj);
            }
        }
        loop {
            let divisor = mat[rank * width + rank];
            let mut swapped_row = false;
            for i in (rank + 1)..height {
                let entry = mat[i * width + rank];
                if entry == 0 {
                    continue;
                }
                let q = if divisor > 0 {
                    entry.div_euclid(divisor)
                } else {
                    let t = entry / divisor;
                    let r = entry % divisor;
                    if r != 0 && (r > 0) != (divisor > 0) {
                        t - 1
                    } else {
                        t
                    }
                };
                for j in rank..width {
                    let prod = q.checked_mul(mat[rank * width + j])?;
                    mat[i * width + j] = mat[i * width + j].checked_sub(prod)?;
                }
                if mat[i * width + rank] != 0 {
                    for col in rank..width {
                        mat.swap(rank * width + col, i * width + col);
                    }
                    swapped_row = true;
                    break;
                }
            }
            if swapped_row {
                continue;
            }
            let mut swapped_col = false;
            for j in (rank + 1)..width {
                let entry = mat[rank * width + j];
                if entry == 0 {
                    continue;
                }
                let q = {
                    let t = entry / divisor;
                    let r = entry % divisor;
                    if r != 0 && (r > 0) != (divisor > 0) {
                        t - 1
                    } else {
                        t
                    }
                };
                for row in rank..height {
                    let prod = q.checked_mul(mat[row * width + rank])?;
                    mat[row * width + j] = mat[row * width + j].checked_sub(prod)?;
                }
                if mat[rank * width + j] != 0 {
                    for row in rank..height {
                        mat.swap(row * width + rank, row * width + j);
                    }
                    swapped_col = true;
                    break;
                }
            }
            if !swapped_col {
                break;
            }
        }
        diag.push(mat[rank * width + rank].checked_abs()?);
        rank += 1;
    }
    Some(diag)
}

/// Returns `None` if any arithmetic overflows `i128` (caller falls back to Python bigints).
pub fn boundary_rank_and_torsion(
    mat: Vec<i128>,
    height: usize,
    width: usize,
) -> Option<(usize, bool)> {
    let diag = smith_diagonal(mat, height, width)?;
    let torsion = diag.iter().any(|&d| d > 1);
    Some((diag.len(), torsion))
}

/// Reduced integral homology of a simplicial complex given by dense per-degree boundary face lists
/// (size 1..ndeg, where `faces[size][ci]` is the list of `(face_idx, coeff)` in `size - 1`).
fn reduced_homology_from_boundaries(
    ndeg: usize,
    deg_counts: &[usize],
    mut cols: Vec<Vec<Option<FxHashMap<usize, i128>>>>,
    mut rows: Vec<Vec<FxHashSet<usize>>>,
) -> Option<Vec<(usize, Vec<i128>)>> {
    // Sparse elimination of ±1 unit pivots.
    let mut alive_cols: Vec<Vec<usize>> = (0..ndeg)
        .map(|sz| if sz == 0 { Vec::new() } else { (0..deg_counts[sz]).collect() })
        .collect();
    let mut next_alive: Vec<usize> = Vec::new();
    let mut targets: Vec<usize> = Vec::new();
    for size in 1..ndeg {
        loop {
            let mut changed = false;
            next_alive.clear();
            for &s in &alive_cols[size] {
                let pivot = match &cols[size][s] {
                    Some(col) => col.iter().find(|&(_, &c)| c == 1 || c == -1).map(|(&f, &c)| (f, c)),
                    None => continue,
                };
                let Some((pivot, cp)) = pivot else {
                    next_alive.push(s);
                    continue;
                };
                let col = cols[size][s].take().unwrap();
                targets.clear();
                targets.extend(rows[size][pivot].iter().copied().filter(|&t| t != s));
                for &t in &targets {
                    let Some(tcol) = cols[size][t].as_mut() else { continue };
                    let q = match tcol.get(&pivot).copied() {
                        Some(v) => v.checked_mul(cp)?,
                        None => continue,
                    };
                    for (&f, &c) in &col {
                        let delta = q.checked_mul(c)?;
                        let cur = tcol.get(&f).copied().unwrap_or(0);
                        let new = cur.checked_sub(delta)?;
                        if new != 0 {
                            if cur == 0 {
                                rows[size][f].insert(t);
                            }
                            tcol.insert(f, new);
                        } else if cur != 0 {
                            tcol.remove(&f);
                            rows[size][f].remove(&t);
                        }
                    }
                }
                for &f in col.keys() {
                    rows[size][f].remove(&s);
                }
                rows[size][pivot].clear();
                if size >= 2 {
                    if let Some(pcol) = cols[size - 1][pivot].take() {
                        for &f in pcol.keys() {
                            rows[size - 1][f].remove(&pivot);
                        }
                    }
                }
                if size + 1 < ndeg {
                    let upper: Vec<usize> = rows[size + 1][s].drain().collect();
                    for t in upper {
                        if let Some(tcol) = cols[size + 1][t].as_mut() {
                            tcol.remove(&s);
                        }
                    }
                }
                changed = true;
            }
            std::mem::swap(&mut alive_cols[size], &mut next_alive);
            if !changed {
                break;
            }
        }
    }
    let mut present: Vec<Vec<usize>> = vec![Vec::new(); ndeg];
    if ndeg > 1 {
        for (fi, r) in rows[1].iter().enumerate() {
            if !r.is_empty() {
                present[0].push(fi);
            }
        }
    }
    for size in 1..ndeg {
        for (ci, col) in cols[size].iter().enumerate() {
            if col.is_some() {
                present[size].push(ci);
            }
        }
    }
    let mut ranks = vec![0usize; ndeg + 1];
    let mut tors: Vec<Vec<i128>> = vec![Vec::new(); ndeg + 1];
    for size in 1..ndeg {
        let low = &present[size - 1];
        let high = &present[size];
        if low.is_empty() || high.is_empty() {
            continue;
        }
        let mut row_idx: FxHashMap<usize, usize> =
            FxHashMap::with_capacity_and_hasher(low.len(), Default::default());
        for (i, &f) in low.iter().enumerate() {
            row_idx.insert(f, i);
        }
        let h = low.len();
        let w = high.len();
        let mut mat = vec![0i128; h * w];
        for (j, &ci) in high.iter().enumerate() {
            if let Some(col) = &cols[size][ci] {
                for (&f, &c) in col {
                    if let Some(&i) = row_idx.get(&f) {
                        mat[i * w + j] = c;
                    }
                }
            }
        }
        let diag = smith_diagonal(mat, h, w)?;
        ranks[size] = diag.len();
        tors[size] = diag.into_iter().filter(|&d| d > 1).collect();
    }
    let mut out = Vec::with_capacity(ndeg);
    for size in 0..ndeg {
        let dim = present[size].len();
        let rank_out = ranks[size];
        let rank_in = ranks[size + 1];
        out.push((dim - rank_out - rank_in, std::mem::take(&mut tors[size + 1])));
    }
    Some(out)
}

/// Reduced integral homology of a simplicial complex given as `u128` bitmasks
/// (exact port of `tools/finite_t0_acyclic_rows.py::reduced_homology`).
///
/// Returns `out[k] = (rank, torsion_divisors)` for reduced `H_{k-1}` (`out[0]` is `H_{-1}`).
/// Returns `None` on empty input or `i128` overflow.
pub fn reduced_homology_simplices(simplices: &[u128]) -> Option<Vec<(usize, Vec<i128>)>> {
    if simplices.is_empty() {
        return None;
    }
    let mut top = 0usize;
    for &s in simplices {
        let c = s.count_ones() as usize;
        if c == 0 {
            return None;
        }
        if c - 1 > top {
            top = c - 1;
        }
    }
    let ndeg = top + 2; // sizes 0..=top+1 (size 0 = empty simplex 0)
    let mut by_deg: Vec<Vec<u128>> = vec![Vec::new(); ndeg];
    by_deg[0].push(0u128);
    for &s in simplices {
        by_deg[s.count_ones() as usize].push(s);
    }
    for v in &mut by_deg {
        v.sort_unstable();
        v.dedup();
    }
    let mut index_of: Vec<FxHashMap<u128, usize>> = Vec::with_capacity(ndeg);
    for v in &by_deg {
        let mut m = FxHashMap::with_capacity_and_hasher(v.len(), Default::default());
        for (i, &s) in v.iter().enumerate() {
            m.insert(s, i);
        }
        index_of.push(m);
    }
    let deg_counts: Vec<usize> = by_deg.iter().map(|v| v.len()).collect();
    let mut cols: Vec<Vec<Option<FxHashMap<usize, i128>>>> = (0..ndeg)
        .map(|sz| vec![None; deg_counts[sz]])
        .collect();
    let mut rows: Vec<Vec<FxHashSet<usize>>> = (0..ndeg)
        .map(|sz| if sz == 0 { Vec::new() } else { vec![FxHashSet::default(); deg_counts[sz - 1]] })
        .collect();
    for size in 1..ndeg {
        for (ci, &s) in by_deg[size].iter().enumerate() {
            let mut col: FxHashMap<usize, i128> = FxHashMap::default();
            if size == 1 {
                col.insert(0, 1);
                rows[1][0].insert(ci);
            } else {
                let mut rest = s;
                let mut k = 0usize;
                while rest != 0 {
                    let bit = rest & rest.wrapping_neg();
                    rest ^= bit;
                    let face = s ^ bit;
                    if face != 0 {
                        if let Some(&fi) = index_of[size - 1].get(&face) {
                            let coeff = if (k & 1) == 1 { -1i128 } else { 1i128 };
                            col.insert(fi, coeff);
                            rows[size][fi].insert(ci);
                        }
                    }
                    k += 1;
                }
            }
            cols[size][ci] = Some(col);
        }
    }
    reduced_homology_from_boundaries(ndeg, &deg_counts, cols, rows)
}

/// Reduced integral homology of the order complex of any finite poset given by its strict lower
/// adjacency lists `strict_down[x] = [y < x]` (arbitrary number of vertices `n`).
pub fn reduced_homology_adj(strict_down: &[Vec<u32>]) -> Option<Vec<(usize, Vec<i128>)>> {
    let n = strict_down.len();
    if n == 0 {
        return None;
    }
    // Enumerate all nonempty chains as sorted ascending Vec<u32>, grouped by chain length (size).
    let mut by_deg: Vec<Vec<Vec<u32>>> = vec![vec![Vec::new()]]; // size 0 = empty simplex
    fn dfs(x: usize, cur: &mut Vec<u32>, strict_down: &[Vec<u32>], by_deg: &mut Vec<Vec<Vec<u32>>>) {
        let sz = cur.len();
        if by_deg.len() <= sz {
            by_deg.resize_with(sz + 1, Vec::new);
        }
        let mut chain = cur.clone();
        chain.sort_unstable();
        by_deg[sz].push(chain);
        for &y in &strict_down[x] {
            cur.push(y);
            dfs(y as usize, cur, strict_down, by_deg);
            cur.pop();
        }
    }
    let mut cur = Vec::with_capacity(8);
    for x in 0..n {
        cur.push(x as u32);
        dfs(x, &mut cur, strict_down, &mut by_deg);
        cur.pop();
    }
    let ndeg = by_deg.len();
    if ndeg <= 1 {
        return None;
    }
    let mut index_of: Vec<FxHashMap<Vec<u32>, usize>> = Vec::with_capacity(ndeg);
    for v in &by_deg {
        let mut m = FxHashMap::with_capacity_and_hasher(v.len(), Default::default());
        for (i, ch) in v.iter().enumerate() {
            m.insert(ch.clone(), i);
        }
        index_of.push(m);
    }
    let deg_counts: Vec<usize> = by_deg.iter().map(|v| v.len()).collect();
    let mut cols: Vec<Vec<Option<FxHashMap<usize, i128>>>> = (0..ndeg)
        .map(|sz| vec![None; deg_counts[sz]])
        .collect();
    let mut rows: Vec<Vec<FxHashSet<usize>>> = (0..ndeg)
        .map(|sz| if sz == 0 { Vec::new() } else { vec![FxHashSet::default(); deg_counts[sz - 1]] })
        .collect();
    let mut face_buf: Vec<u32> = Vec::with_capacity(ndeg);
    for size in 1..ndeg {
        for (ci, ch) in by_deg[size].iter().enumerate() {
            let mut col: FxHashMap<usize, i128> = FxHashMap::default();
            if size == 1 {
                col.insert(0, 1);
                rows[1][0].insert(ci);
            } else {
                for k in 0..size {
                    face_buf.clear();
                    face_buf.extend_from_slice(&ch[..k]);
                    face_buf.extend_from_slice(&ch[k + 1..]);
                    if let Some(&fi) = index_of[size - 1].get(&face_buf) {
                        let coeff = if (k & 1) == 1 { -1i128 } else { 1i128 };
                        col.insert(fi, coeff);
                        rows[size][fi].insert(ci);
                    }
                }
            }
            cols[size][ci] = Some(col);
        }
    }
    reduced_homology_from_boundaries(ndeg, &deg_counts, cols, rows)
}

/// Reduced integral homology of the order complex of the subposet `mask` of `downs` (`n <= 128`).
pub fn reduced_homology_poset(downs: &[u128], mask: u128) -> Option<Vec<(usize, Vec<i128>)>> {
    let n = downs.len();
    if n == 0 || n > 128 || mask == 0 {
        return None;
    }
    let mut strict_down = vec![0u128; n];
    for x in 0..n {
        if ((mask >> x) & 1) != 0 {
            strict_down[x] = downs[x] & mask & !(1u128 << x);
        }
    }
    let mut simplices: Vec<u128> = Vec::new();
    fn dfs(x: usize, cur: u128, strict_down: &[u128], out: &mut Vec<u128>) {
        out.push(cur);
        let mut below = strict_down[x];
        while below != 0 {
            let y = below.trailing_zeros() as usize;
            below &= below - 1;
            dfs(y, cur | (1u128 << y), strict_down, out);
        }
    }
    let mut m = mask;
    while m != 0 {
        let x = m.trailing_zeros() as usize;
        m &= m - 1;
        dfs(x, 1u128 << x, &strict_down, &mut simplices);
    }
    reduced_homology_simplices(&simplices)
}

/// Choose a smallest eligible pair per word (`tools/gen_finite_t0_unions.py::candidates`).
/// `items` must already be sorted by `-n` (and tie-broken identically to Python `sorted(data, key=lambda w: -data[w][0])`).
pub fn unions_candidates(
    items: &[(u32, u32, i32)],
    both_mask: u32,
    either_mask: u32,
) -> Vec<(u32, u32, u32, u32)> {
    let mut best: FxHashMap<u32, (u32, u32, u32)> = FxHashMap::default();
    let len = items.len();
    for i in 0..len {
        let (x, n, e) = items[i];
        let x_conn = (x & (1 << 13)) != 0;
        for j in (i + 1)..len {
            let (y, m, f) = items[j];
            let invariant = x_conn && n > m;
            if !invariant && (((x | y) & (1 << 20)) != 0 || ((x & y) & (1 << 7)) != 0) {
                continue;
            }
            let euler_bit = if e + f == 0 { 1u32 << 31 } else { 0 };
            let word = (x & y & both_mask) | ((x | y) & either_mask) | euler_bit;
            let pair = (n + m, x, y);
            match best.get_mut(&word) {
                Some(cur) => {
                    if pair < *cur {
                        *cur = pair;
                    }
                }
                None => {
                    best.insert(word, pair);
                }
            }
        }
    }
    best.into_iter().map(|(w, (s, x, y))| (w, s, x, y)).collect()
}

/// Stateful index accelerating the `connected × partners` distinct-sum pairing inside
/// `tools/gen_finite_t0_catalogue.py::smaller_plan`.
pub struct DistinctSumIndex {
    relevant: u32,
    retract_mask: u32,
    both_mask: u32,
    either_mask: u32,
    limit: u32,
    // Preserve insertion order for deterministic `offer` tie-breaking.
    connected_keys: Vec<u32>,
    connected: FxHashMap<u32, (u32, u32, u32)>,
    partners_keys: Vec<u32>,
    partners: FxHashMap<u32, (u32, u32, u32)>,
    /// Optional best known `(n, m)` cost per target word `w` so dominated offers are filtered
    /// out before crossing back to Python.
    best: FxHashMap<u32, (u32, u32)>,
}

impl DistinctSumIndex {
    pub fn new(relevant: u32, retract_mask: u32, both_mask: u32, either_mask: u32, limit: u32) -> Self {
        Self {
            relevant,
            retract_mask,
            both_mask,
            either_mask,
            limit,
            connected_keys: Vec::new(),
            connected: FxHashMap::default(),
            partners_keys: Vec::new(),
            partners: FxHashMap::default(),
            best: FxHashMap::default(),
        }
    }

    pub fn note_cost(&mut self, w: u32, n: u32, m: u32) {
        match self.best.get_mut(&w) {
            Some(cur) if (n, m) < *cur => *cur = (n, m),
            None => {
                self.best.insert(w, (n, m));
            }
            _ => {}
        }
    }

    #[inline]
    fn distinct_sum(&self, x: u32, y: u32) -> Option<u32> {
        if (x & 8193) != 8192 || (y & 1) != 0 {
            return None;
        }
        if (y & !x & self.retract_mask) == 0 {
            return None;
        }
        if ((x | y) & (1 << 31)) == 0 && ((x & y) & (1 << 28)) == 0 {
            return None;
        }
        Some((x & y & (self.both_mask | (1 << 31))) | ((x | y) & self.either_mask))
    }

    /// Process one non-discrete word `(x, n, m)` and return all improved `(w, n_sum, m_sum, a, b)`
    /// offers with `n_sum <= limit` in exact Python iteration order.
    pub fn update(&mut self, x: u32, n: u32, m: u32) -> Vec<(u32, u32, u32, u32, u32)> {
        if (x & 1) != 0 {
            return Vec::new();
        }
        let key = x & self.relevant;
        let candidate = (n, m, x);
        let mut offers = Vec::new();
        if (x & 8192) != 0 {
            let improved = match self.connected.get_mut(&key) {
                Some(cur) => {
                    if candidate < *cur {
                        *cur = candidate;
                        true
                    } else {
                        false
                    }
                }
                None => {
                    self.connected_keys.push(key);
                    self.connected.insert(key, candidate);
                    true
                }
            };
            if improved {
                for &pk in &self.partners_keys {
                    let &(ny, my, y) = &self.partners[&pk];
                    let ns = n + ny;
                    if ns <= self.limit {
                        if let Some(w) = self.distinct_sum(x, y) {
                            let ms = m + my;
                            if self.best.get(&w).is_none_or(|&b| (ns, ms) < b) {
                                offers.push((w, ns, ms, x, y));
                            }
                        }
                    }
                }
            }
        }
        let improved_p = match self.partners.get_mut(&key) {
            Some(cur) => {
                if candidate < *cur {
                    *cur = candidate;
                    true
                } else {
                    false
                }
            }
            None => {
                self.partners_keys.push(key);
                self.partners.insert(key, candidate);
                true
            }
        };
        if improved_p {
            for &ck in &self.connected_keys {
                let &(ny, my, y) = &self.connected[&ck];
                let ns = ny + n;
                if ns <= self.limit {
                    if let Some(w) = self.distinct_sum(y, x) {
                        let ms = my + m;
                        if self.best.get(&w).is_none_or(|&b| (ns, ms) < b) {
                            offers.push((w, ns, ms, y, x));
                        }
                    }
                }
            }
        }
        offers
    }
}

/// Sieve `[0, 2^n_bits)` keeping all `x` such that `x & mask != value` for every `(mask, value)`
/// in `rules` (`monographs/wip/compact-connected-cw-complexes/generate.py::count_table`).
pub fn sieve_cube(n_bits: u32, rules: &[(u32, u32)]) -> Vec<u32> {
    let total = 1u32 << n_bits;
    let mut out = Vec::new();
    for x in 0..total {
        if rules.iter().all(|&(m, v)| (x & m) != v) {
            out.push(x);
        }
    }
    out
}

/// Unary construction closure (`tools/gen_finite_t0_compact.py::closure`).
pub fn compact_closure(words: &[u32], connected_only: bool, rigidify: bool) -> Vec<u32> {
    const PRESERVED_MASK: u32 = (1 << 8)
        | (1 << 9)
        | (1 << 10)
        | (1 << 11)
        | (1 << 12)
        | (1 << 21)
        | (1 << 23)
        | (1 << 24)
        | (1 << 25)
        | (1 << 26)
        | (1 << 29)
        | (1 << 30)
        | (1 << 31);
    const NO_TWIN_OR_RIGID: u32 = (1 << 8) | (1 << 11);

    let mut seen: FxHashSet<u32> = words.iter().copied().collect();
    let mut queue: Vec<u32> = seen.iter().copied().collect();
    while let Some(w) = queue.pop() {
        // double(w, connected_only)
        if (!connected_only || (w & (1 << 13)) != 0) && (w & 1) == 0 {
            let v = (w & PRESERVED_MASK) | ((w & (1 << 6)) << 1);
            if seen.insert(v) {
                queue.push(v);
            }
        }
        // twin(w) & rigid(w)
        if (w & NO_TWIN_OR_RIGID) == 0 {
            let t = (w & !192) | 1024 | ((w & 64) << 1);
            if seen.insert(t) {
                queue.push(t);
            }
            if rigidify {
                let r = (w & 4_293_406_720u32)
                    | 192
                    | (1 << 20)
                    | if (w & 4096) != 0 { 0 } else { 1024 };
                if seen.insert(r) {
                    queue.push(r);
                }
            }
        }
    }
    // caps(seen): w ^ (1 << 10) where w & (1 << 10) and not w & ((1 << 8) | (1 << 11))
    let caps: Vec<u32> = seen
        .iter()
        .copied()
        .filter(|&w| (w & (1 << 10)) != 0 && (w & NO_TWIN_OR_RIGID) == 0)
        .map(|w| w ^ (1 << 10))
        .collect();
    seen.extend(caps);
    seen.into_iter().collect()
}

/// For each `(w, nw, ew)` in `w_items`, compute the union of `w` and all words reachable by
/// pairing `w` with any `(x, nx, ex)` in `primary_items` (exact batch equivalent of calling
/// `unions.candidates({w: data[w], x: data[x]})` for each `x in primary` in
/// `tools/gen_finite_t0_compact.py::_plan`), closed under `compact_closure(..., true, true)`.
pub fn unions_pair_gains_closed(
    w_items: &[(u32, i32, i32)],
    primary_items: &[(u32, i32, i32)],
    both_mask: u32,
    either_mask: u32,
) -> Vec<Vec<u32>> {
    const CONN_BIT: u32 = 1 << 13;
    const FAIL_EITHER: u32 = 1 << 20;
    const FAIL_BOTH: u32 = 1 << 7;
    const EULER_BIT: u32 = 1 << 31;

    w_items
        .iter()
        .map(|&(w, nw, ew)| {
            let mut gains: Vec<u32> = Vec::with_capacity(64);
            gains.push(w);
            for &(x, nx, ex) in primary_items {
                if x == w {
                    continue;
                }
                // Match `sorted({w, x}, key=lambda v: -data[v][0])` (Python sort is stable;
                // dict insertion order has `w` first, `x` second, so ties keep `(w, x)`).
                let (a, na, ea, b, nb, eb) = if nw >= nx {
                    (w, nw, ew, x, nx, ex)
                } else {
                    (x, nx, ex, w, nw, ew)
                };
                let invariant = (a & CONN_BIT) != 0 && na > nb;
                if !invariant && (((a | b) & FAIL_EITHER) != 0 || ((a & b) & FAIL_BOTH) != 0) {
                    continue;
                }
                let word = (a & b & both_mask)
                    | ((a | b) & either_mask)
                    | if ea + eb == 0 { EULER_BIT } else { 0 };
                gains.push(word);
            }
            compact_closure(&gains, false, true)
        })
        .collect()
}

/// One round of weighted lazy greedy set cover + reverse delete over `rows` (`u32` bit vectors)
/// and `candidates` (each a slice of `(coord, polarity)` literals), matching
/// `tools/gen_finite_t0_upper_bound_full.py::lazy_cover`.
pub fn lazy_cover_round(
    rows: &[u32],
    candidates: &[Vec<(u8, bool)>],
    costs: &[f64],
    n_coords: usize,
) -> Result<Vec<usize>, String> {
    use std::cmp::Ordering;
    use std::collections::BinaryHeap;

    #[derive(Clone, Copy)]
    struct Entry {
        neg_ratio: f64,
        idx: usize,
    }
    impl PartialEq for Entry {
        fn eq(&self, other: &Self) -> bool {
            self.neg_ratio.to_bits() == other.neg_ratio.to_bits() && self.idx == other.idx
        }
    }
    impl Eq for Entry {}
    impl PartialOrd for Entry {
        fn partial_cmp(&self, other: &Self) -> Option<Ordering> {
            Some(self.cmp(other))
        }
    }
    impl Ord for Entry {
        fn cmp(&self, other: &Self) -> Ordering {
            // Min-heap on (neg_ratio, idx): smaller neg_ratio (larger gain/cost) pops first,
            // ties broken by smaller idx.
            other
                .neg_ratio
                .total_cmp(&self.neg_ratio)
                .then_with(|| other.idx.cmp(&self.idx))
        }
    }

    let nrows = rows.len();
    let nw = nrows.div_ceil(64);
    if nrows == 0 {
        return Ok(Vec::new());
    }
    let last_mask = if nrows % 64 == 0 {
        !0u64
    } else {
        (1u64 << (nrows % 64)) - 1
    };

    // false_of[2*c + 0] = rows where coord c is 0 (falsifies (c, True))
    // false_of[2*c + 1] = rows where coord c is 1 (falsifies (c, False))
    let mut false_of = vec![0u64; 2 * n_coords * nw];
    for (j, &r) in rows.iter().enumerate() {
        let w = j >> 6;
        let bit = 1u64 << (j & 63);
        for c in 0..n_coords {
            let slot = if ((r >> c) & 1) != 0 { 2 * c + 1 } else { 2 * c };
            false_of[slot * nw + w] |= bit;
        }
    }

    // Build exclusion bitset for each candidate clause.
    let nc = candidates.len();
    let mut ex = vec![0u64; nc * nw];
    let mut heap = BinaryHeap::with_capacity(nc);
    for (ci, cl) in candidates.iter().enumerate() {
        let dst = &mut ex[ci * nw..(ci + 1) * nw];
        for w in 0..nw {
            dst[w] = if w + 1 == nw { last_mask } else { !0u64 };
        }
        for &(coord, pol) in cl {
            let slot = 2 * (coord as usize) + usize::from(!pol);
            let src = &false_of[slot * nw..(slot + 1) * nw];
            for w in 0..nw {
                dst[w] &= src[w];
            }
        }
        let mut cnt = 0u32;
        for &v in dst.iter() {
            cnt += v.count_ones();
        }
        if cnt > 0 {
            let neg_ratio = -(cnt as f64 / costs[ci]);
            if neg_ratio < 0.0 {
                heap.push(Entry { neg_ratio, idx: ci });
            }
        }
    }

    let mut rem = vec![!0u64; nw];
    rem[nw - 1] = last_mask;
    let mut rem_count = nrows as u32;
    let mut picked: Vec<usize> = Vec::new();

    while rem_count > 0 {
        let best = loop {
            let Some(top) = heap.peek().copied() else {
                return Err("a sampled row is excluded by no candidate clause; raise --max-length".to_string());
            };
            let src = &ex[top.idx * nw..(top.idx + 1) * nw];
            let mut gain = 0u32;
            for w in 0..nw {
                gain += (src[w] & rem[w]).count_ones();
            }
            if gain == 0 {
                heap.pop();
            } else {
                let nr = -(gain as f64 / costs[top.idx]);
                if nr == top.neg_ratio {
                    heap.pop();
                    break top.idx;
                } else {
                    heap.pop();
                    heap.push(Entry { neg_ratio: nr, idx: top.idx });
                }
            }
        };
        picked.push(best);
        let src = &ex[best * nw..(best + 1) * nw];
        let mut new_rem = 0u32;
        for w in 0..nw {
            rem[w] &= !src[w];
            new_rem += rem[w].count_ones();
        }
        rem_count = new_rem;
    }

    // Reverse delete (most expensive first, preserving Python's stable sort order on -costs[j]).
    let mut order = picked.clone();
    order.sort_by(|&a, &b| (-costs[a]).total_cmp(&(-costs[b])));
    let mut cov = vec![0u64; nw];
    for j in order {
        cov.fill(0);
        for &k in &picked {
            if k == j {
                continue;
            }
            let src = &ex[k * nw..(k + 1) * nw];
            for w in 0..nw {
                cov[w] |= src[w];
            }
        }
        let full_ok = cov[..nw - 1].iter().all(|&v| v == !0u64) && cov[nw - 1] == last_mask;
        if full_ok {
            picked.retain(|&k| k != j);
        }
    }
    Ok(picked)
}

/// Fast Rust check for whether a finite poset is rigid (has only the identity automorphism).
pub fn poset_is_rigid(n: usize, downs: &[u64], ups: &[u64]) -> bool {
    if n <= 1 {
        return true;
    }
    let w = words_for(n);
    // Color refinement by (|down|, |up|) iterating until stable; if every color is a singleton,
    // the poset is immediately rigid!
    let mut colors = vec![0usize; n];
    let mut sigs: Vec<(usize, Vec<usize>, Vec<usize>, usize)> = Vec::with_capacity(n);
    loop {
        sigs.clear();
        for p in 0..n {
            let mut dcols = Vec::new();
            let drow = &downs[p * w..(p + 1) * w];
            for ww in 0..w {
                let mut m = drow[ww];
                while m != 0 {
                    let b = m.trailing_zeros() as usize;
                    dcols.push(colors[(ww << 6) + b]);
                    m &= m - 1;
                }
            }
            dcols.sort_unstable();
            let mut ucols = Vec::new();
            let urow = &ups[p * w..(p + 1) * w];
            for ww in 0..w {
                let mut m = urow[ww];
                while m != 0 {
                    let b = m.trailing_zeros() as usize;
                    ucols.push(colors[(ww << 6) + b]);
                    m &= m - 1;
                }
            }
            ucols.sort_unstable();
            sigs.push((colors[p], dcols, ucols, p));
        }
        sigs.sort_unstable();
        let mut next_colors = vec![0usize; n];
        let mut c = 0usize;
        for i in 0..n {
            if i > 0
                && (sigs[i].0 != sigs[i - 1].0
                    || sigs[i].1 != sigs[i - 1].1
                    || sigs[i].2 != sigs[i - 1].2)
            {
                c += 1;
            }
            next_colors[sigs[i].3] = c;
        }
        let n_classes = c + 1;
        if n_classes == n {
            return true;
        }
        if next_colors == colors {
            break;
        }
        colors = next_colors;
    }
    // Build color-class initial domains and ask `automorphism_group_bounded` (which early-exits
    // on the first non-identity automorphism if we check `Rigid`!).
    let mut class_masks: Vec<Vec<u64>> = Vec::new();
    let max_c = *colors.iter().max().unwrap_or(&0);
    class_masks.resize(max_c + 1, vec![0u64; w]);
    for (p, &c) in colors.iter().enumerate() {
        class_masks[c][p >> 6] |= 1u64 << (p & 63);
    }
    let mut init = vec![0u64; n * w];
    for p in 0..n {
        init[p * w..(p + 1) * w].copy_from_slice(&class_masks[colors[p]]);
    }
    // Check if any point x can map to a distinct y in its color class.
    for x in 0..n {
        let cm = &class_masks[colors[x]];
        for ww in 0..w {
            let mut m = cm[ww];
            if ww == (x >> 6) {
                m &= !(1u64 << (x & 63));
            }
            while m != 0 {
                let y = (ww << 6) + m.trailing_zeros() as usize;
                m &= m - 1;
                let mut trial = init.clone();
                trial[x * w..(x + 1) * w].fill(0);
                trial[x * w + (y >> 6)] = 1u64 << (y & 63);
                if find_first_automorphism(n, downs, ups, &trial).is_some() {
                    return false;
                }
            }
        }
    }
    true
}

/// Compute all non-automorphism boolean decoration flags of a finite T0 poset in Rust
/// (`tools/finite_poset_search.py::decoration_values`), supporting arbitrary `n`.
/// Returns `(discrete, indiscrete, empty, size_one, almost_discrete, uniquely_homogeneous,
/// normal, completely_normal, semiregular, extremally_disconnected, dim_at_most_one,
/// connected, hereditarily_connected, hyperconnected, ultraconnected, biconnected)`.
pub fn poset_decoration_flags(
    n: usize,
    downs: &[u64],
    ups: &[u64],
) -> [bool; 17] {
    if n == 0 {
        return [true, true, true, false, false, true, true, true, true, true, true, true, true, true, true, true, false];
    }
    let w = words_for(n);
    let mut full = vec![!0u64; w];
    let rem = n & 63;
    if rem != 0 {
        full[w - 1] = (1u64 << rem) - 1;
    }
    let mut adj = vec![0u64; n * w];
    let mut minima = vec![0u64; w];
    let mut maxima = vec![0u64; w];
    let mut n_maxima = 0usize;
    let mut n_minima = 0usize;
    let mut hereditarily_connected = true;

    for i in 0..n {
        let mut d_cnt = 0u32;
        let mut u_cnt = 0u32;
        let mut full_adj = true;
        for k in 0..w {
            let dk = downs[i * w + k];
            let uk = ups[i * w + k];
            d_cnt += dk.count_ones();
            u_cnt += uk.count_ones();
            let ak = dk | uk;
            adj[i * w + k] = ak;
            if ak != full[k] {
                full_adj = false;
            }
        }
        if !full_adj {
            hereditarily_connected = false;
        }
        if d_cnt == 1 {
            minima[i >> 6] |= 1u64 << (i & 63);
            n_minima += 1;
        }
        if u_cnt == 1 {
            maxima[i >> 6] |= 1u64 << (i & 63);
            n_maxima += 1;
        }
    }

    // BFS connected check from 0
    let mut seen = vec![0u64; w];
    seen[0] = 1u64;
    let mut stack = vec![0usize];
    let mut seen_cnt = 1usize;
    while let Some(u) = stack.pop() {
        for k in 0..w {
            let mut diff = adj[u * w + k] & !seen[k];
            if diff != 0 {
                seen[k] |= diff;
                while diff != 0 {
                    let b = diff.trailing_zeros() as usize;
                    stack.push((k << 6) + b);
                    seen_cnt += 1;
                    diff &= diff - 1;
                }
            }
        }
    }
    let connected = seen_cnt == n;
    let discrete = n_minima == n;
    let indiscrete = n <= 1;
    let almost_discrete = n - n_maxima == 1;
    let uniquely_homogeneous = discrete && n <= 2;

    let mut normal = true;
    let mut dim_at_most_one = true;
    let mut completely_normal = true;
    for p in 0..n {
        let mut lc = 0u32;
        for k in 0..w {
            lc += (downs[p * w + k] & minima[k]).count_ones();
        }
        if lc > 1 {
            normal = false;
        }
        if lc > 2 {
            dim_at_most_one = false;
        }
        if completely_normal {
            let prow = &downs[p * w..(p + 1) * w];
            'cn: for k in 0..w {
                let mut m = prow[k];
                while m != 0 {
                    let i = (k << 6) + m.trailing_zeros() as usize;
                    m &= m - 1;
                    let arow = &adj[i * w..(i + 1) * w];
                    for kk in 0..w {
                        if (arow[kk] & prow[kk]) != prow[kk] {
                            completely_normal = false;
                            break 'cn;
                        }
                    }
                }
            }
        }
    }

    let mut extremally_disconnected = true;
    let mut semiregular = true;
    let mut closure = vec![0u64; w];
    for p in 0..n {
        let urow = &ups[p * w..(p + 1) * w];
        if extremally_disconnected {
            let mut mc = 0u32;
            for k in 0..w {
                mc += (urow[k] & maxima[k]).count_ones();
            }
            if mc > 1 {
                extremally_disconnected = false;
            }
        }
        if semiregular {
            closure.fill(0);
            for i in 0..n {
                let irow = &ups[i * w..(i + 1) * w];
                let mut meets = false;
                for k in 0..w {
                    if (urow[k] & irow[k]) != 0 {
                        meets = true;
                        break;
                    }
                }
                if meets {
                    closure[i >> 6] |= 1u64 << (i & 63);
                }
            }
            // interior == urow?
            for i in 0..n {
                let irow = &ups[i * w..(i + 1) * w];
                let mut inside = true;
                for k in 0..w {
                    if (irow[k] & closure[k]) != irow[k] {
                        inside = false;
                        break;
                    }
                }
                let in_u = ((urow[i >> 6] >> (i & 63)) & 1) != 0;
                if inside != in_u {
                    semiregular = false;
                    break;
                }
            }
        }
    }

    let hyperconnected = n_maxima <= 1;
    let ultraconnected = n_minima <= 1;
    let biconnected = if !connected {
        false
    } else {
        // Two disjoint edges exist?
        let mut edges: Vec<(usize, usize)> = Vec::new();
        for j in 0..n {
            for k in 0..w {
                let mut m = downs[j * w + k];
                if k == (j >> 6) {
                    m &= !(1u64 << (j & 63));
                }
                while m != 0 {
                    let i = (k << 6) + m.trailing_zeros() as usize;
                    edges.push((i, j));
                    m &= m - 1;
                }
            }
        }
        let mut has_disjoint = false;
        'bic: for a in 0..edges.len() {
            let (u1, v1) = edges[a];
            for &(u2, v2) in &edges[a + 1..] {
                if u1 != u2 && u1 != v2 && v1 != u2 && v1 != v2 {
                    has_disjoint = true;
                    break 'bic;
                }
            }
        }
        !has_disjoint
    };

    let has_dispersion_point = if !connected {
        false
    } else {
        let mut found_dp = false;
        for point in 0..n {
            let pw = point >> 6;
            let pmask = !(1u64 << (point & 63));
            let mut ok = true;
            for i in 0..n {
                if i == point {
                    continue;
                }
                let mut cnt = 0u32;
                for k in 0..w {
                    let v = adj[i * w + k] & if k == pw { pmask } else { !0u64 };
                    cnt += v.count_ones();
                }
                if cnt != 1 {
                    ok = false;
                    break;
                }
            }
            if ok {
                found_dp = true;
                break;
            }
        }
        found_dp
    };

    [
        discrete,
        indiscrete,
        false,
        n == 1,
        almost_discrete,
        uniquely_homogeneous,
        normal,
        completely_normal,
        semiregular,
        extremally_disconnected,
        dim_at_most_one,
        connected,
        hereditarily_connected,
        hyperconnected,
        ultraconnected,
        biconnected,
        has_dispersion_point,
    ]
}

/// Upper-set bitmasks from lower-set bitmasks (`n <= 64`, exact port of
/// `tools/finite_poset_search.upper_sets`).
pub fn poset_upper_sets(downs: &[u64]) -> Vec<u64> {
    let n = downs.len();
    let mut rows = vec![0u64; n];
    for (point, &lower) in downs.iter().enumerate() {
        let mut mask = lower;
        let bit = 1u64 << point;
        while mask != 0 {
            let below = mask.trailing_zeros() as usize;
            rows[below] |= bit;
            mask &= mask - 1;
        }
    }
    rows
}

/// Deterministic isomorphism-invariant color refinement (`n <= 64`, exact port of
/// `tools/finite_poset_search.refinement`).
pub fn poset_refinement(downs: &[u64], ups: &[u64]) -> Vec<Vec<usize>> {
    let n = downs.len();
    if n == 0 {
        return Vec::new();
    }
    let mut colors = vec![0u32; n];
    let mut sigs: Vec<(u32, Vec<u32>, Vec<u32>)> = Vec::with_capacity(n);
    let mut order_idx: Vec<usize> = (0..n).collect();
    let mut refined = vec![0u32; n];
    let mut num_groups;
    loop {
        sigs.clear();
        for p in 0..n {
            let mut lo = Vec::new();
            let mut m = downs[p];
            while m != 0 {
                let i = m.trailing_zeros() as usize;
                lo.push(colors[i]);
                m &= m - 1;
            }
            lo.sort_unstable();
            let mut hi = Vec::new();
            let mut u = ups[p];
            while u != 0 {
                let i = u.trailing_zeros() as usize;
                hi.push(colors[i]);
                u &= u - 1;
            }
            hi.sort_unstable();
            sigs.push((colors[p], lo, hi));
        }
        order_idx.clear();
        order_idx.extend(0..n);
        order_idx.sort_by(|&a, &b| sigs[a].cmp(&sigs[b]));
        num_groups = 0u32;
        for (pos, &p) in order_idx.iter().enumerate() {
            if pos > 0 && sigs[p] != sigs[order_idx[pos - 1]] {
                num_groups += 1;
            }
            refined[p] = num_groups;
        }
        if refined == colors {
            break;
        }
        std::mem::swap(&mut colors, &mut refined);
    }
    let mut groups: Vec<Vec<usize>> = vec![Vec::new(); (num_groups + 1) as usize];
    for (i, &c) in colors.iter().enumerate() {
        groups[c as usize].push(i);
    }
    groups
}

/// Multi-word upper-set bitmasks for arbitrary `n`.
pub fn poset_upper_sets_words(n: usize, downs: &[u64]) -> Vec<u64> {
    let w = words_for(n);
    if n == 0 || w == 0 {
        return Vec::new();
    }
    let mut ups = vec![0u64; n * w];
    for point in 0..n {
        let p_word = point >> 6;
        let p_bit = 1u64 << (point & 63);
        let row = &downs[point * w..(point + 1) * w];
        for (wi, &word_in) in row.iter().enumerate() {
            let mut m = word_in;
            while m != 0 {
                let below = (wi << 6) + m.trailing_zeros() as usize;
                ups[below * w + p_word] |= p_bit;
                m &= m - 1;
            }
        }
    }
    ups
}

/// Deterministic isomorphism-invariant color refinement for arbitrary `n`
/// (exact port of `tools/finite_poset_search.refinement`).
pub fn poset_refinement_words(n: usize, downs: &[u64], ups: &[u64]) -> Vec<Vec<usize>> {
    if n == 0 {
        return Vec::new();
    }
    let w = words_for(n);
    if w == 1 {
        return poset_refinement(downs, ups);
    }
    // Pre-extract lower/upper neighbor lists once so refinement iterations only index `colors`.
    let mut lo_adj: Vec<Vec<usize>> = Vec::with_capacity(n);
    let mut hi_adj: Vec<Vec<usize>> = Vec::with_capacity(n);
    for p in 0..n {
        let mut lo = Vec::new();
        for (wi, &word_in) in downs[p * w..(p + 1) * w].iter().enumerate() {
            let mut m = word_in;
            while m != 0 {
                lo.push((wi << 6) + m.trailing_zeros() as usize);
                m &= m - 1;
            }
        }
        lo_adj.push(lo);
        let mut hi = Vec::new();
        for (wi, &word_in) in ups[p * w..(p + 1) * w].iter().enumerate() {
            let mut m = word_in;
            while m != 0 {
                hi.push((wi << 6) + m.trailing_zeros() as usize);
                m &= m - 1;
            }
        }
        hi_adj.push(hi);
    }
    let mut colors = vec![0u32; n];
    let mut sigs: Vec<(u32, Vec<u32>, Vec<u32>)> = Vec::with_capacity(n);
    let mut order_idx: Vec<usize> = (0..n).collect();
    let mut refined = vec![0u32; n];
    let mut num_groups;
    loop {
        sigs.clear();
        for p in 0..n {
            let mut lo: Vec<u32> = lo_adj[p].iter().map(|&i| colors[i]).collect();
            lo.sort_unstable();
            let mut hi: Vec<u32> = hi_adj[p].iter().map(|&i| colors[i]).collect();
            hi.sort_unstable();
            sigs.push((colors[p], lo, hi));
        }
        order_idx.clear();
        order_idx.extend(0..n);
        order_idx.sort_by(|&a, &b| sigs[a].cmp(&sigs[b]));
        num_groups = 0u32;
        for (pos, &p) in order_idx.iter().enumerate() {
            if pos > 0 && sigs[p] != sigs[order_idx[pos - 1]] {
                num_groups += 1;
            }
            refined[p] = num_groups;
        }
        if refined == colors {
            break;
        }
        std::mem::swap(&mut colors, &mut refined);
    }
    let mut groups: Vec<Vec<usize>> = vec![Vec::new(); (num_groups + 1) as usize];
    for (i, &c) in colors.iter().enumerate() {
        groups[c as usize].push(i);
    }
    groups
}

/// Equitable refinement on the cover graph (`tools/finite_t0_reduce.py::_refine`).
fn refine_cover(mut colours: Vec<u32>, lc: &[Vec<usize>], uc: &[Vec<usize>]) -> Vec<u32> {
    let n = colours.len();
    let mut count = {
        let mut tmp = colours.clone();
        tmp.sort_unstable();
        tmp.dedup();
        tmp.len()
    };
    let mut sigs: Vec<(u32, Vec<u32>, Vec<u32>)> = Vec::with_capacity(n);
    let mut order_idx: Vec<usize> = (0..n).collect();
    let mut next = vec![0u32; n];
    loop {
        sigs.clear();
        for x in 0..n {
            let mut lo: Vec<u32> = lc[x].iter().map(|&y| colours[y]).collect();
            lo.sort_unstable();
            let mut hi: Vec<u32> = uc[x].iter().map(|&y| colours[y]).collect();
            hi.sort_unstable();
            sigs.push((colours[x], lo, hi));
        }
        order_idx.clear();
        order_idx.extend(0..n);
        order_idx.sort_by(|&a, &b| sigs[a].cmp(&sigs[b]));
        let mut new_count = 0u32;
        for (pos, &x) in order_idx.iter().enumerate() {
            if pos > 0 && sigs[x] != sigs[order_idx[pos - 1]] {
                new_count += 1;
            }
            next[x] = new_count;
        }
        let palette_len = (new_count + 1) as usize;
        if palette_len == count {
            return next;
        }
        std::mem::swap(&mut colours, &mut next);
        count = palette_len;
    }
}

fn normalise_colours(colours: &[u32]) -> Vec<u32> {
    let n = colours.len();
    let mut order_idx: Vec<usize> = (0..n).collect();
    order_idx.sort_unstable_by_key(|&x| colours[x]);
    let mut out = vec![0u32; n];
    let mut cur = 0u32;
    for (pos, &x) in order_idx.iter().enumerate() {
        if pos > 0 && colours[x] != colours[order_idx[pos - 1]] {
            cur += 1;
        }
        out[x] = cur;
    }
    out
}

fn target_cell(colours: &[u32]) -> Vec<usize> {
    let n = colours.len();
    let mut cells: Vec<Vec<usize>> = vec![Vec::new(); n];
    for (x, &c) in colours.iter().enumerate() {
        cells[c as usize].push(x);
    }
    let mut best_c = usize::MAX;
    let mut best_len = usize::MAX;
    for (c, members) in cells.iter().enumerate() {
        if members.len() > 1 && (members.len() < best_len || (members.len() == best_len && c < best_c)) {
            best_len = members.len();
            best_c = c;
        }
    }
    std::mem::take(&mut cells[best_c])
}

fn individualise(colours: &[u32], v: usize, lc: &[Vec<usize>], uc: &[Vec<usize>]) -> Vec<u32> {
    let mut next: Vec<u32> = colours.iter().map(|&c| 2 * c + 1).collect();
    next[v] = 2 * colours[v];
    let norm = normalise_colours(&next);
    let refd = refine_cover(norm, lc, uc);
    normalise_colours(&refd)
}

fn in_orbit(v: usize, targets: &[usize], generators: &[&Vec<usize>], n: usize) -> bool {
    if generators.is_empty() {
        return false;
    }
    let mut seen = vec![false; n];
    seen[v] = true;
    let mut stack = vec![v];
    while let Some(x) = stack.pop() {
        if targets.contains(&x) {
            return true;
        }
        for g in generators {
            let y = g[x];
            if !seen[y] {
                seen[y] = true;
                stack.push(y);
            }
        }
    }
    false
}

/// Canonical relabelling of a finite poset (`tools/finite_t0_reduce.py::canonical`).
/// Returns `(labels, encoding, exact)` where `labels[x]` is the canonical label of `x`,
/// `encoding` is the sorted list of covering pairs `(upper, lower)`, and `exact` is `true`
/// iff the search finished within `budget` nodes.
pub fn poset_canonical(n: usize, downs: &[u64], budget: usize) -> (Vec<usize>, Vec<(usize, usize)>, bool) {
    if n == 0 {
        return (Vec::new(), Vec::new(), true);
    }
    let w = words_for(n);
    // Cover lists (exact port of `cover_lists`)
    let mut lc: Vec<Vec<usize>> = vec![Vec::new(); n];
    let mut uc: Vec<Vec<usize>> = vec![Vec::new(); n];
    let mut strict = vec![0u64; w];
    let mut rest = vec![0u64; w];
    for x in 0..n {
        strict.copy_from_slice(&downs[x * w..(x + 1) * w]);
        clear_bit(&mut strict, x);
        rest.copy_from_slice(&strict);
        for wi in 0..w {
            let mut m = strict[wi];
            while m != 0 {
                let y = (wi << 6) + m.trailing_zeros() as usize;
                m &= m - 1;
                if (rest[y >> 6] >> (y & 63)) & 1 != 0 {
                    let y_row = &downs[y * w..(y + 1) * w];
                    for k in 0..w {
                        let mut y_strict = y_row[k];
                        if k == (y >> 6) {
                            y_strict &= !(1u64 << (y & 63));
                        }
                        rest[k] &= !y_strict;
                    }
                }
            }
        }
        for wi in 0..w {
            let mut m = rest[wi];
            while m != 0 {
                let y = (wi << 6) + m.trailing_zeros() as usize;
                m &= m - 1;
                lc[x].push(y);
                uc[y].push(x);
            }
        }
    }

    let down_counts: Vec<usize> = (0..n).map(|x| popcount(&downs[x * w..(x + 1) * w])).collect();
    let ups = poset_upper_sets_words(n, downs);
    let up_counts: Vec<usize> = (0..n).map(|x| popcount(&ups[x * w..(x + 1) * w])).collect();

    let mut topo: Vec<usize> = (0..n).collect();
    topo.sort_by_key(|&x| down_counts[x]);
    let mut depth = vec![0usize; n];
    for &x in &topo {
        if let Some(m) = lc[x].iter().map(|&y| depth[y]).max() {
            depth[x] = 1 + m;
        }
    }
    let mut height = vec![0usize; n];
    for &x in topo.iter().rev() {
        if let Some(m) = uc[x].iter().map(|&y| height[y]).max() {
            height[x] = 1 + m;
        }
    }

    let init_sigs: Vec<(usize, usize, usize, usize, usize, usize)> = (0..n)
        .map(|x| (depth[x], height[x], lc[x].len(), uc[x].len(), down_counts[x], up_counts[x]))
        .collect();
    let mut init_order: Vec<usize> = (0..n).collect();
    init_order.sort_by(|&a, &b| init_sigs[a].cmp(&init_sigs[b]));
    let mut init_colours = vec![0u32; n];
    let mut cur = 0u32;
    for (pos, &x) in init_order.iter().enumerate() {
        if pos > 0 && init_sigs[x] != init_sigs[init_order[pos - 1]] {
            cur += 1;
        }
        init_colours[x] = cur;
    }
    let root = refine_cover(init_colours, &lc, &uc);

    // Twin generators
    let mut twins: FxHashMap<(Vec<usize>, Vec<usize>), Vec<usize>> = FxHashMap::default();
    for x in 0..n {
        let mut l = lc[x].clone();
        l.sort_unstable();
        let mut u = uc[x].clone();
        u.sort_unstable();
        twins.entry((l, u)).or_default().push(x);
    }
    let mut automs: Vec<Vec<usize>> = Vec::new();
    for group in twins.values() {
        for pair in group.windows(2) {
            let mut g: Vec<usize> = (0..n).collect();
            g.swap(pair[0], pair[1]);
            automs.push(g);
        }
    }

    struct State<'a> {
        n: usize,
        budget: usize,
        lc: &'a [Vec<usize>],
        uc: &'a [Vec<usize>],
        automs: Vec<Vec<usize>>,
        best_enc: Option<Vec<(usize, usize)>>,
        best_labels: Vec<u32>,
        first: FxHashMap<Vec<(usize, usize)>, Vec<u32>>,
        nodes: usize,
        exhausted: bool,
    }

    impl<'a> State<'a> {
        fn is_discrete(&self, colours: &[u32]) -> bool {
            // `colours` is normalized to 0..k-1, so discrete iff max == n - 1
            colours.iter().copied().max().is_some_and(|m| m as usize + 1 == self.n)
        }

        fn leaf(&mut self, colours: Vec<u32>) {
            let mut enc: Vec<(usize, usize)> = Vec::new();
            for x in 0..self.n {
                let cx = colours[x] as usize;
                for &y in &self.lc[x] {
                    enc.push((cx, colours[y] as usize));
                }
            }
            enc.sort_unstable();
            if let Some(other) = self.first.get(&enc) {
                let mut inverse = vec![0usize; self.n];
                for (x, &lab) in other.iter().enumerate() {
                    inverse[lab as usize] = x;
                }
                let g: Vec<usize> = (0..self.n).map(|x| inverse[colours[x] as usize]).collect();
                self.automs.push(g);
            } else {
                self.first.insert(enc.clone(), colours.clone());
            }
            if self.best_enc.as_ref().is_none_or(|b| enc < *b) {
                self.best_enc = Some(enc);
                self.best_labels = colours;
            }
        }

        fn search(&mut self, mut colours: Vec<u32>, prefix: &mut Vec<usize>) {
            self.nodes += 1;
            if self.is_discrete(&colours) {
                self.leaf(colours);
                return;
            }
            if self.nodes > self.budget {
                self.exhausted = true;
                if self.best_enc.is_none() {
                    while !self.is_discrete(&colours) {
                        let v = target_cell(&colours)[0];
                        colours = individualise(&colours, v, self.lc, self.uc);
                    }
                    self.leaf(colours);
                }
                return;
            }
            let cell = target_cell(&colours);
            let mut tried: Vec<usize> = Vec::new();
            for v in cell {
                if !tried.is_empty() {
                    let stab: Vec<&Vec<usize>> = self
                        .automs
                        .iter()
                        .filter(|g| prefix.iter().all(|&p| g[p] == p))
                        .collect();
                    if in_orbit(v, &tried, &stab, self.n) {
                        continue;
                    }
                }
                tried.push(v);
                let next = individualise(&colours, v, self.lc, self.uc);
                prefix.push(v);
                self.search(next, prefix);
                prefix.pop();
                if self.exhausted {
                    return;
                }
            }
        }
    }

    let mut st = State {
        n,
        budget,
        lc: &lc,
        uc: &uc,
        automs,
        best_enc: None,
        best_labels: Vec::new(),
        first: FxHashMap::default(),
        nodes: 0,
        exhausted: false,
    };
    let mut prefix = Vec::new();
    st.search(root, &mut prefix);
    let labels: Vec<usize> = st.best_labels.into_iter().map(|c| c as usize).collect();
    let enc = st.best_enc.unwrap_or_default();
    (labels, enc, !st.exhausted)
}

/// Free + cyclic reduction of a signed-generator word (`+g` / `-g`, `g >= 1`), matching
/// `tools/finite_poset_search.py::reduce_word`.
fn reduce_signed_word(word: &[i32]) -> Vec<i32> {
    let mut reduced: Vec<i32> = Vec::with_capacity(word.len());
    for &sym in word {
        if reduced.last().copied() == Some(-sym) {
            reduced.pop();
        } else {
            reduced.push(sym);
        }
    }
    let mut left = 0usize;
    let mut right = reduced.len();
    while left + 1 < right && reduced[left] == -reduced[right - 1] {
        left += 1;
        right -= 1;
    }
    if left == 0 && right == reduced.len() {
        reduced
    } else {
        reduced[left..right].to_vec()
    }
}

/// Combined algebraic invariants of a connected subposet `points` of `downs`:
/// order complex -> exact elementary-collapse `simplicial_core` -> integral homology
/// `(betti, torsion_divisors)` -> `fundamental_presentation` `(n_generators, relators)`.
///
/// Works for arbitrary poset size `n` (`downs` is `n * w` words, `points` is `w` words,
/// `w = n.div_ceil(64)`). Returns `None` if `points` is empty or `i128` overflows.
pub fn poset_component_algebra(
    n: usize,
    downs: &[u64],
    points: &[u64],
) -> Option<(Vec<usize>, Vec<Vec<i128>>, usize, Vec<Vec<i32>>)> {
    use std::cmp::Reverse;
    use std::collections::BinaryHeap;

    let w = n.div_ceil(64);
    if n == 0 || downs.len() != n * w || points.len() != w {
        return None;
    }
    let mut verts: Vec<u32> = Vec::new();
    for wi in 0..w {
        let mut word = points[wi];
        while word != 0 {
            let tz = word.trailing_zeros() as usize;
            let v = wi * 64 + tz;
            if v < n {
                verts.push(v as u32);
            }
            word &= word - 1;
        }
    }
    if verts.is_empty() {
        return None;
    }

    // Order vertices by subposet lower-set size so every `u < v` precedes `v` even when
    // `downs` is not a linear extension (matching `finite_poset_search.order_complex`).
    let mut vert_order: Vec<(u32, u32)> = verts
        .iter()
        .map(|&v| {
            let row = &downs[v as usize * w..(v as usize + 1) * w];
            let mut cnt = 0u32;
            for wi in 0..w {
                cnt += (row[wi] & points[wi]).count_ones();
            }
            (cnt, v)
        })
        .collect();
    vert_order.sort_unstable();

    // 1. Order complex: exact match to `finite_poset_search.order_complex(points, down)`.
    let mut chains: Vec<Vec<u32>> = vec![Vec::new()];
    for &(_, v) in &vert_order {
        let row = &downs[v as usize * w..(v as usize + 1) * w];
        let prev_len = chains.len();
        for ci in 0..prev_len {
            let ok = chains[ci]
                .iter()
                .all(|&u| (row[u as usize >> 6] >> (u & 63)) & 1 != 0);
            if ok {
                let mut next = Vec::with_capacity(chains[ci].len() + 1);
                next.extend_from_slice(&chains[ci]);
                next.push(v);
                next.sort_unstable();
                chains.push(next);
            }
        }
    }
    // Drop the empty chain at index 0.
    chains.swap_remove(0);
    if chains.is_empty() {
        return None;
    }

    // Sort simplices in exact Python integer-bitmask ascending order:
    // `sum(1 << v for v in a) < sum(1 << v for v in b)` iff `a.iter().rev() < b.iter().rev()`.
    chains.sort_unstable_by(|a, b| a.iter().rev().cmp(b.iter().rev()));
    chains.dedup();

    let m = chains.len();
    let mut id_of: FxHashMap<&[u32], usize> = FxHashMap::with_capacity_and_hasher(m, Default::default());
    for (i, s) in chains.iter().enumerate() {
        id_of.insert(s.as_slice(), i);
    }

    // 2. Build face/coface incidence and run exact `simplicial_core` elementary collapses.
    let mut faces_of: Vec<Vec<(usize, u32)>> = vec![Vec::new(); m];
    let mut cofaces: Vec<Vec<usize>> = vec![Vec::new(); m];
    let mut tmp_face: Vec<u32> = Vec::with_capacity(8);
    for (sid, s) in chains.iter().enumerate() {
        if s.len() <= 1 {
            continue;
        }
        let mut flist = Vec::with_capacity(s.len());
        for pos in 0..s.len() {
            tmp_face.clear();
            tmp_face.extend_from_slice(&s[..pos]);
            tmp_face.extend_from_slice(&s[pos + 1..]);
            if let Some(&fid) = id_of.get(tmp_face.as_slice()) {
                flist.push((fid, s[pos]));
                cofaces[fid].push(sid);
            }
        }
        faces_of[sid] = flist;
    }

    let mut alive = vec![true; m];
    // Min-heap on `(sid, missing_point, fid)` — `sid` order equals exact integer-bitmask order.
    let mut free: BinaryHeap<Reverse<(u32, u32, u32)>> = BinaryHeap::new();
    for fid in 0..m {
        if cofaces[fid].len() == 1 {
            let sid = cofaces[fid][0];
            if let Some(&(_, pt)) = faces_of[sid].iter().find(|&&(f, _)| f == fid) {
                free.push(Reverse((sid as u32, pt, fid as u32)));
            }
        }
    }

    while let Some(Reverse((sid_u32, _pt, fid_u32))) = free.pop() {
        let sid = sid_u32 as usize;
        let fid = fid_u32 as usize;
        if !alive[sid] || !alive[fid] || cofaces[fid].len() != 1 || cofaces[fid][0] != sid {
            continue;
        }
        alive[fid] = false;
        alive[sid] = false;
        for rem_id in [fid, sid] {
            for &(sub_fid, _) in &faces_of[rem_id] {
                let cf = &mut cofaces[sub_fid];
                if let Some(pos) = cf.iter().position(|&x| x == rem_id) {
                    cf.swap_remove(pos);
                }
                if alive[sub_fid] && cf.len() == 1 {
                    let other = cf[0];
                    if let Some(&(_, miss_pt)) = faces_of[other].iter().find(|&&(f, _)| f == sub_fid) {
                        free.push(Reverse((other as u32, miss_pt, sub_fid as u32)));
                    }
                }
            }
        }
    }

    // 3. Integral homology via sparse ±1 elimination (`reduced_homology_from_boundaries`).
    let mut top = 0usize;
    for (sid, s) in chains.iter().enumerate() {
        if alive[sid] && s.len() - 1 > top {
            top = s.len() - 1;
        }
    }
    let ndeg = top + 2; // sizes 0..=top+1
    let mut deg_counts = vec![0usize; ndeg];
    deg_counts[0] = 1;
    let mut local_idx = vec![0usize; m];
    for (sid, s) in chains.iter().enumerate() {
        if alive[sid] {
            let sz = s.len();
            local_idx[sid] = deg_counts[sz];
            deg_counts[sz] += 1;
        }
    }
    let mut cols: Vec<Vec<Option<FxHashMap<usize, i128>>>> = (0..ndeg)
        .map(|sz| vec![None; deg_counts[sz]])
        .collect();
    let mut rows: Vec<Vec<FxHashSet<usize>>> = (0..ndeg)
        .map(|sz| if sz == 0 { Vec::new() } else { vec![FxHashSet::default(); deg_counts[sz - 1]] })
        .collect();
    for (sid, s) in chains.iter().enumerate() {
        if !alive[sid] {
            continue;
        }
        let sz = s.len();
        let ci = local_idx[sid];
        let mut col: FxHashMap<usize, i128> = FxHashMap::default();
        if sz == 1 {
            col.insert(0, 1);
            rows[1][0].insert(ci);
        } else {
            for (k, &(fid, _)) in faces_of[sid].iter().enumerate() {
                if alive[fid] {
                    let fi = local_idx[fid];
                    let coeff = if (k & 1) == 1 { -1i128 } else { 1i128 };
                    col.insert(fi, coeff);
                    rows[sz][fi].insert(ci);
                }
            }
        }
        cols[sz][ci] = Some(col);
    }
    let reduced = reduced_homology_from_boundaries(ndeg, &deg_counts, cols, rows)?;
    let mut betti = Vec::with_capacity(top + 1);
    let mut tors = Vec::with_capacity(top + 1);
    for (deg, (r, t)) in reduced.into_iter().skip(1).enumerate() {
        betti.push(if deg == 0 { r + 1 } else { r });
        tors.push(t);
    }

    // 4. Fundamental group presentation: exact match to `finite_poset_search.fundamental_presentation`.
    let mut parent: Vec<u32> = (0..n as u32).collect();
    let find_root = |parent: &[u32], mut x: u32| -> u32 {
        while x != parent[x as usize] {
            x = parent[x as usize];
        }
        x
    };
    let mut edge_gen: FxHashMap<(u32, u32), i32> = FxHashMap::default();
    let mut num_gens: usize = 0;
    for (sid, s) in chains.iter().enumerate() {
        if !alive[sid] || s.len() != 2 {
            continue;
        }
        let (a, b) = (s[0], s[1]);
        let ra = find_root(&parent, a);
        let rb = find_root(&parent, b);
        if ra != rb {
            parent[ra as usize] = rb;
            edge_gen.insert((a, b), 0);
        } else {
            num_gens += 1;
            edge_gen.insert((a, b), num_gens as i32);
        }
    }
    let mut active_gens = num_gens;
    let mut relators: Vec<Vec<i32>> = Vec::new();
    let mut raw_tri = Vec::with_capacity(3);
    for (sid, s) in chains.iter().enumerate() {
        if !alive[sid] || s.len() != 3 {
            continue;
        }
        let (a, b, c) = (s[0], s[1], s[2]);
        raw_tri.clear();
        for sym in [
            edge_gen.get(&(a, b)).copied().unwrap_or(0),
            edge_gen.get(&(b, c)).copied().unwrap_or(0),
            -edge_gen.get(&(a, c)).copied().unwrap_or(0),
        ] {
            if sym != 0 {
                raw_tri.push(sym);
            }
        }
        let word = reduce_signed_word(&raw_tri);
        if !word.is_empty() {
            relators.push(word);
        }
    }

    let mut eliminable: FxHashMap<Vec<i32>, Option<i32>> = FxHashMap::default();
    let mut mult: FxHashMap<i32, u32> = FxHashMap::default();
    let mut scratch: Vec<i32> = Vec::new();
    loop {
        let mut found: Option<(usize, i32)> = None;
        for (idx, word) in relators.iter().enumerate() {
            let sym = if let Some(&cached) = eliminable.get(word) {
                cached
            } else {
                mult.clear();
                for &s in word {
                    *mult.entry(s.abs()).or_insert(0) += 1;
                }
                let picked = word.iter().copied().find(|&s| mult[&s.abs()] == 1);
                eliminable.insert(word.clone(), picked);
                picked
            };
            if let Some(s) = sym {
                found = Some((idx, s));
                break;
            }
        }
        let Some((idx, sym)) = found else {
            break;
        };
        let word = relators.remove(idx);
        let pos = word.iter().position(|&s| s == sym).unwrap();
        let mut rest: Vec<i32> = Vec::with_capacity(word.len() - 1);
        rest.extend_from_slice(&word[pos + 1..]);
        rest.extend_from_slice(&word[..pos]);
        let inv: Vec<i32> = rest.iter().rev().map(|&x| -x).collect();
        active_gens -= 1;

        let neg_sym = -sym;
        let mut next_rels: Vec<Vec<i32>> = Vec::with_capacity(relators.len());
        for w in relators {
            if !w.contains(&sym) && !w.contains(&neg_sym) {
                next_rels.push(w);
                continue;
            }
            scratch.clear();
            for &ch in &w {
                if ch == sym {
                    scratch.extend_from_slice(&inv);
                } else if ch == neg_sym {
                    scratch.extend_from_slice(&rest);
                } else {
                    scratch.push(ch);
                }
            }
            let red = reduce_signed_word(&scratch);
            if !red.is_empty() {
                next_rels.push(red);
            }
        }
        relators = next_rels;
    }

    Some((betti, tors, active_gens, relators))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn dismantle_and_euler_on_chain_and_circle() {
        // 3-element chain 0 < 1 < 2: downs = [0b001, 0b011, 0b111]
        let chain = [0b001u64, 0b011, 0b111];
        assert_eq!(euler_characteristic(3, &chain), 1);
        let (steps, rem) = dismantle(3, &chain);
        assert_eq!(steps.len(), 2);
        assert_eq!(popcount(&rem), 1);

        // 4-point non-Hausdorff circle: 0,1 minimal; 2,3 maximal above both 0 and 1.
        let circle = [0b0001u64, 0b0010, 0b0111, 0b1011];
        assert_eq!(euler_characteristic(4, &circle), 0);
        let (steps_c, rem_c) = dismantle(4, &circle);
        assert!(steps_c.is_empty());
        assert_eq!(rem_c, vec![0b1111]);
    }

    #[test]
    fn aut_group_and_boundary_rank() {
        // 4-point circle has Aut = Z/2 x Z/2 (abelian, non-rigid) and a fixed-point-free swap.
        let downs = [0b0001u64, 0b0010, 0b0111, 0b1011];
        let ups = [0b1101u64, 0b1110, 0b0100, 0b1000];
        let init = [0b0011u64, 0b0011, 0b1100, 0b1100];
        assert_eq!(
            automorphism_group_bounded(4, &downs, &ups, &init, 0),
            AutGroupOutcome::Abelian
        );
        let fpf_init = [0b0010u64, 0b0001, 0b1000, 0b0100];
        assert_eq!(
            find_first_automorphism(4, &downs, &ups, &fpf_init),
            Some(vec![1, 0, 3, 2])
        );
        // Diagonalize [[2, 0], [0, 1]] -> rank 2, torsion true.
        assert_eq!(boundary_rank_and_torsion(vec![2, 0, 0, 1], 2, 2), Some((2, true)));
        assert_eq!(boundary_rank_and_torsion(vec![1, 1, 1, 1], 2, 2), Some((1, false)));
        // Reduced homology of 4-point circle: H_{-1}=0, H_0=0, H_1=Z.
        let circle128 = [0b0001u128, 0b0010, 0b0111, 0b1011];
        assert_eq!(
            reduced_homology_poset(&circle128, 0b1111),
            Some(vec![(0, vec![]), (0, vec![]), (1, vec![])])
        );
    }

    #[test]
    fn canonical_and_wide_refinement() {
        // Two isomorphic relabellings of the 4-point circle must produce identical canonical encodings.
        let c1 = [0b0001u64, 0b0010, 0b0111, 0b1011];
        // Swap (0,1) and (2,3) and interleave: 0,2 minimal; 1,3 maximal above {0,2}.
        let c2 = [0b0001u64, 0b0111, 0b0100, 0b1101];
        let (l1, e1, ex1) = poset_canonical(4, &c1, 4000);
        let (l2, e2, ex2) = poset_canonical(4, &c2, 4000);
        assert!(ex1 && ex2);
        assert_eq!(e1, e2);
        assert_eq!(l1.len(), 4);
        assert_eq!(l2.len(), 4);

        // 70-point chain (2 words per row) tests multi-word upper_sets and refinement.
        let n = 70usize;
        let w = 2usize;
        let mut downs = vec![0u64; n * w];
        for i in 0..n {
            for j in 0..=i {
                downs[i * w + (j >> 6)] |= 1u64 << (j & 63);
            }
        }
        let ups = poset_upper_sets_words(n, &downs);
        let groups = poset_refinement_words(n, &downs, &ups);
        assert_eq!(groups.len(), n);

        // poset_component_algebra on 4-point circle (both linear extension and non-linear-extension labels).
        let (betti, tors, gens, rels) =
            poset_component_algebra(4, &c1, &[0b1111]).expect("circle algebra");
        assert_eq!(betti, vec![1, 1]);
        assert!(tors.iter().all(|t| t.is_empty()));
        assert_eq!(gens, 1);
        assert!(rels.is_empty());
        // Reversed-label 4-point circle: maximal points 0,1 above minimal points 2,3.
        let c_rev = [0b1101u64, 0b1110, 0b0100, 0b1000];
        let (b_rev, t_rev, g_rev, r_rev) =
            poset_component_algebra(4, &c_rev, &[0b1111]).expect("reversed circle algebra");
        assert_eq!(b_rev, vec![1, 1]);
        assert!(t_rev.iter().all(|t| t.is_empty()));
        assert_eq!(g_rev, 1);
        assert!(r_rev.is_empty());

        // 70-point crown (35 minimal 0..35, 35 maximal 35..70, each maximal i+35 above i and (i+1)%35):
        // tests multi-word (>64 vertex) poset_component_algebra -> circle (H_0=Z, H_1=Z, free π₁ rank 1).
        let mut crown = vec![0u64; n * w];
        for i in 0..35usize {
            crown[i * w + (i >> 6)] |= 1u64 << (i & 63);
            let m = 35 + i;
            let nxt = (i + 1) % 35;
            crown[m * w + (m >> 6)] |= 1u64 << (m & 63);
            crown[m * w + (i >> 6)] |= 1u64 << (i & 63);
            crown[m * w + (nxt >> 6)] |= 1u64 << (nxt & 63);
        }
        let all70 = vec![u64::MAX, (1u64 << 6) - 1];
        let (b70, t70, g70, r70) =
            poset_component_algebra(n, &crown, &all70).expect("70-crown algebra");
        assert_eq!(b70, vec![1, 1]);
        assert!(t70.iter().all(|t| t.is_empty()));
        assert_eq!(g70, 1);
        assert!(r70.is_empty());
    }
}
