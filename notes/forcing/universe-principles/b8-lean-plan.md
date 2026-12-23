# Lean plan for the rows of property-B-8.md (not A, not B)

23 December 2026 (UTC). Files: `lean/TopologyByExample/Wip/NarrowRows/`.

## 1. Which principle does each row satisfy, and what is in Lean?
| row | principle | in Lean | missing |
|---|---|---|---|
| 7 Q T (3.4) | `TreeSplitting`. LS+ is false (Q-set), FG is false (non(M) > aleph1), DP gives at most not A | the model and its profile (`RandomTreeIteration/QSet.lean`), the rules from `TreeSplitting` (Wip/EfimovTree) | an `IsStaged` system for a finite support iteration with permutation posets and the covering property 3.1 to 3.3. No model with such a system exists in Lean; worker ae6b estimates 4700 to 6400 lines |
| 6B T power, plain (2.1) | LS | `randomPoset_aleph2_supportedSplittingIn`; both Laver models | Borel's conjecture after aleph2 random reals; routine values |
| 11P S power (2.2) | LS | LS, Pa | Hirschorn's theorem (paper not public) |

**Order.** 6B T power and plain first (one theorem gives both), against the order in the task, since 7 Q T costs several times as much. Then 7 Q T.

## 2. A gap in the printed proof for 6B T, and another proof
Judah-Shelah-Woodin, Lemma 3.8 (page 268, read as an image) uses Ex(h(f|n)) = mu[p = f|n] with h(s) = mu[p = s]. By their Definition 3.2, Ex(h(f|n)) is the sum over s of mu[p = s] mu[f|n = s]. This is the claimed value only if p and f are independent. *Example:* f_a = r + x_a with one random real r and old reals x_a. All f_a|n are uniform, so Ex(h(f_a|n)) = 2^-n for every h of sum 1, whatever p is; but p = f_0|n gives mu[p = f_0|n] = 1. So the property (\*) of 3.3 does not give 3.8 as printed. I do not say that the theorem is false. The proof below does not use (\*).

**Theorem.** N satisfies the avoidance property (P) and b > aleph1. Then Borel's conjecture holds after adding kappa >= aleph2 random reals.

**(P), Lean `HitAvoidanceIn`.** H is a set of tuples (n, xi, k, i) (value i hits xi at coordinate k and level n), *sparse*: for each n there is K such that K different xi are never hit by one value at a large coordinate. Then there is f such that for each g <= f all but countably many xi are hit by g(n) at f(n) only for finitely many n. *Needed also:* one f for aleph1 many H, and f above a given function.
(P) holds in the Laver model: one Laver real (thin the successors of a node by pigeonhole, then fusion), and the Laver property of the rest.

**Proof of the theorem.** Let p0 force that x_xi (xi < omega1) are functions with x_xi(k) <= k, pairwise different from some k on. Tables of conditions for them have supports in A = e''omega1. Choose z(a,i) (a < omega1, i < omega) different coordinates outside A, Z_a = {z(a,i)}, C_a = e''a, V_a = C_a u Z_a, Bad_a = (A - C_a) u Z_a. G_a = tables g for sequences of numbers whose supports, and the support of p0, miss Bad_a. J(x,k,g) = mu(p0 and x(k) = g(n)) (g(n) given).
1. *Finite types.* For xi, k, a, eps there is a clopen name c on finitely many coordinates of V_a with |J(x_xi,k,g) - J(c,g)| <= eps for all g in G_a. *Proof:* approximate x_xi(k) by a clopen name on a finite F contained in A; exchange the coordinates in F - C_a with fresh ones in Z_a. This preserves the measure, p0 and g.
2. The set of codes c is countable, the same for all a. Let t_{xi,a}(n,k) be the least code which is close at level n. As b > aleph1 one u bounds all t_{xi,a} except at finitely many (n,k).
3. H_a: a finite set s of codes <= u(n,k) hits xi at (n,k) if t_{xi,a}(n,k) is in s, and some g in G_a has J(c,k,g) >= 2^-(n+1) for all c in s. *Sparse:* then J(x_xi,k,g) >= 2^-(n+2) for the K members xi. But the sum of J(x_xi,k,g) is at most 1 + K mu(two of them agree at k), and this tends to 1.
4. The number of such s is bounded by a function of (n,k); slow down the coordinate so that the codes of s are below it. Let f be as in (P) for all H_a.
5. If g is a sequence of the extension, its table has a countable support, so g is in G_a for some a. Apply (P) to s_n = {c <= u : J(c, f(n), g(n)) >= 2^-(n+1)}. So for all but countably many xi, J(x_xi, f(n), g(n)) <= 2^-n for large n. By Borel-Cantelli p0 forces x_xi(f(n)) = g(n) only finitely often. Two sequences g, h do not guess all x_xi. QED

*Lean.* `MeasureRep` (RandomSouslin) gives an outer probability space in which almost every point gives a generic filter, and comparison of measures inside the model. J >= 2^-n is expressed by one condition r of measure >= 2^-n below which the agreement is dense.

## 3. Files
1. `HitThin`, `HitAvoid`, `HitNode`, `HitLaver`, `HitIteration`: (P) in the Laver model. **Done** (04:14 UTC, built, standard axioms).
2. `HitFamily`: aleph1 many H, bounds by a function. 3. Tables, supports. 4. Clopen names, exchange. 5. Types, sparseness. 6. The theorem. 7. The models: with `SupportedSplittingIn`, tree, b, non(M), cov(M), no Q-set, power.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.

## Status, 23 December 2026, 05:15 UTC
**6B T, power and plain, are finished in Lean** (`Wip/NarrowRows/RandomRow.lean`: `realised_random_laver_splitting`, `realised_random_laver_power_splitting`; main step `RandomTable.borelIn_randomPoset` in `RandomBorel.lean`). The proof in Lean is simpler than the one in section 2:

* no fresh coordinates and no names for clopen sets. A name for a number is coded by a finite table (error below 2^-(n+3)) and by the marks of its first m coins, relative to a countable set of old coins (`RandomCodes`). A permutation of the coins compares two names with one code (`RandomTypes.measure_correct_le`);
* a set of codes is hit at (n, k) if one guess which uses only old coins is correct with probability at least 2^-(n+1) for all names with a code in the set (`RandomHits`). These relations are sparse, as the names differ from some coordinate on;
* b > aleph1 bounds the codes, the avoidance property of the ground model gives the coordinates (`RandomAvoid`), and the Borel-Cantelli lemma finishes the proof (`RandomBorel`);
* it holds for random reals at every kappa containing omega, not only for kappa >= aleph2.

Not done: 7 Q T, and the 11P S row.
