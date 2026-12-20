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
                    for col in 0..width {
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
                for row in 0..height {
                    let prod = q.checked_mul(mat[row * width + rank])?;
                    mat[row * width + j] = mat[row * width + j].checked_sub(prod)?;
                }
                if mat[rank * width + j] != 0 {
                    for row in 0..height {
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
                    if n + ny <= self.limit {
                        if let Some(w) = self.distinct_sum(x, y) {
                            offers.push((w, n + ny, m + my, x, y));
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
                if ny + n <= self.limit {
                    if let Some(w) = self.distinct_sum(y, x) {
                        offers.push((w, ny + n, my + m, y, x));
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
}
