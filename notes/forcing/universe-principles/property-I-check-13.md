# Property I, check 13: `property-I-10.md`, sections 8 and 9

Second reader, 23 December 2026. Read: sections 8 to 10 in full, and section 1 for the setting. Nothing was compiled. Refereed: Observation 49, Theorem 50, Lemma 51, (KP) with its partial solution, Propositions 52, 53, 54.
Not refereed: 8.1 (BT), the attempts and "points of failure", the remarks on PFA and on averages. PUBLISHED facts quoted there were not looked up.

## 0. Errors first

**1. (KP) as worded is false, in ZFC** (section 3 below; X = 2^{omega1} is a counterexample). So neither b = c nor d = c proves it. The recursion planned after Lemma 51 cannot rest on it. Theorem 50 and Lemma 51 are not affected.
**2. Lemma 51, the choice of d.** The proof fixes one d and applies the hypothesis to all K n A_{s_0}, s_0 a finite pattern on d. The hypothesis gives a number d(s_0) for each s_0. It has to be said that one d serves all, and that e_x comes from X^d for x < d. Repair in section 2.
**3. The partial solution of (KP) asks too much.** b > aleph1 is enough in place of p > aleph1, and for points a_n of countable character b > aleph1 is exactly what is needed (section 3).
**4. Proposition 54, the coordinate i is not needed.** The claim holds without F_i, and is then already the proposition (section 5).
**5. The programme needs 2^{aleph1} = aleph2,** which is not said. A stage X^g of weight aleph1 may have 2^{aleph1} points, and all its convergent sequences must be listed in type omega2.
With this hypothesis diamond holds on {d < omega2 : cf d = omega} (Shelah; PUBLISHED, recalled), so the diamond is no further assumption. Theorem 50 itself assumes that the sequences are killed, so it is not concerned.

| Item | Verdict |
|---|---|
| Observation 49 | CORRECT |
| Theorem 50, and "beta N can appear only in the last limit of a level" | CORRECT |
| Lemma 51 | CORRECT AFTER REPAIR (2) |
| (KP) | **FALSE in ZFC as worded** |
| Partial solution of (KP) | CORRECT; b > aleph1 suffices |
| Proposition 52 | CORRECT |
| Proposition 53 | CORRECT |
| Proposition 54 and its inner claim | CORRECT; simpler and more general |

No row is settled and none is claimed. No values.

## 1. Observation 49 and Theorem 50

**49.** Z is the intersection over m of cl(union of V_n, n > m). It misses each V_k, as V_k is clopen and disjoint from the later V_n. A point outside Z has a neighbourhood meeting only finitely many V_n, so O, the union of the V_{2n}, is clopen in the complement of Z. After the doubling every lift of a_{2n} is on one side and every lift of a_{2n+1} on the other. So no choice of lifts converges. CORRECT.

**50.** "Killed at d'" must mean that no choice of lifts to Y_{d'} converges; 49 gives this.
* *beta N.* A copy K of beta N carries c = aleph2 independent clopen sets, each the trace of a clopen set of the space. So a small space contains no copy.
* *Limits d <= omega1.* aleph2 clopen sets come from at most aleph1 stages, so aleph2 of them from one stage. They are independent on the image of K. CORRECT.
* *pi-character.* Let countably many nonempty open sets form a local pi-base at y in Y_{omega1}. Shrink them to clopen sets; these come from one stage d < omega1. Y_{d+1} maps onto Y_d x 2, so each of them contains points with both values of the new coordinate. So none is inside the clopen neighbourhood of y given by the value of y at this coordinate. CORRECT.
* *Sequences.* Countably many distinct points are separated at some stage d < omega1. There their images form a nontrivial convergent sequence, which is killed at d'. CORRECT.
* *Successor steps in a level.* X^{g+1} is the union of two disjoint clopen parts, each homeomorphic to a closed subspace of X^g. Let (e_x) be independent on K = K_0 u K_1. If they are not independent on K_0, a finite pattern s has A_s n K_0 empty, and the other e_x are independent on A_s n K, a part of K_1. So one part carries aleph2 independent sets. This half sentence should be added. CORRECT.
* *Limits of cofinality at most omega1:* as above, by regularity of aleph2. CORRECT.

## 2. Lemma 51

**Repair.** "The trace of K on Z_g" is pi_g[K] n Z_g. The hypothesis is monotone: if it holds with d, it holds with every larger d. For each finite pattern s_0 with K n A_{s_0} nonempty apply it to K n A_{s_0} and the e_x, x not in dom s_0, and get d(s_0).
There is a club of d < omega2 such that d(s_0) <= d for all patterns s_0 on d, and e_x comes from X^d for all x < d. Fix such a d.

**The proof with this d.** Claim: for g >= d, c clopen in X^g and s_0 a pattern on d, some s extending s_0 on d and some clopen c* of X^d have the same trace as c on K n A_s. Take the least g for which it fails.
* g = d is trivial, and at limits c comes from an earlier stage.
* g = g' + 1: some s_1 extending s_0 has pi_{g'}[K n A_{s_1}] disjoint from Z_{g'}. Here one uses that the A_s come from X^d, so that they commute with the projection. Over this closed set the projection from X^g is a homeomorphism. So c has the trace of a clopen c' of X^{g'}, and the claim for g', c', s_1 gives s.

So for x >= d the set e_x agrees with a clopen set of X^d on some K n A_{s_x}. There are aleph1 patterns, so one s serves aleph2 many x. As these x are not in dom s, the e_x are independent on K n A_s, and their copies are independent on its image in X^d. X^d is small, as d < omega2. Contradiction. CORRECT.

**What (KP) would give.** If a side of some e in E_j misses Z, then E_j is not independent on Z, whatever K is. With E_j = {e_x : x < d} minus finite sets, for the guessed d, this is the hypothesis of 51. This reduction is right. Only (KP) is false.

## 3. (KP)

**Statement read.** X compact, zero-dimensional, of weight aleph1; a_n -> p nontrivially; E_j (j < aleph1) infinite families of clopen sets. Wanted: clopen V_n containing a_n such that for each j some e in E_j has almost all V_n on the side of e that contains p.

**Proposition A (ZFC). (KP) fails for X = 2^{omega1}, for every sequence a_n -> p.** *It fails also in the weak form "E_j is not independent on Z", Z the set of 49.*
*Proof.* Let I_j (j < omega1) be pairwise disjoint infinite subsets of omega1 (countable or not), and E_j the family of the sets {x : x(i) = p(i)}, i in I_j. Each E_j is independent. Let V_n be given, with finite supports F_n, and let S be the union of the F_n. S is countable, so some I_j is disjoint from S. For i in I_j each V_n contains points with both values at i, so no V_n is on one side.
For the weak form let t be a finite pattern on I_j. Each V_n contains a point z_n extending t. A cluster point of (z_n) extends t and is in Z. So E_j is independent on Z. QED

**Proposition B (ZFC, where it fails in general).** *Let (e_i : i < omega1) be clopen sets such that for each choice of neighbourhoods V_n of a_n only countably many i have almost all V_n on one side of e_i. Then (KP) fails at (a_n).* Proof: divide the e_i into aleph1 disjoint infinite families. QED
* This covers every X whose clopen algebra lies between Clop(2^{omega1}) and RO(2^{omega1}), the spaces of section 1: a nonempty regular open set has countable support.
* It also covers the situation described under "Point of failure" for T^omega: if b_i is constant on no neighbourhood of q^g_k for all but countably many i, then not only is the partial solution not available, (KP) is false there for families of the b_i. (I did not check the description itself, which is a sketch.)

**Proposition C (sequences of countable type).** *(i) If b > aleph1, (KP) holds whenever there are countable families W_n of neighbourhoods of a_n as in the partial solution, in particular if all a_n have countable character. (ii) If b = aleph1, there is a counterexample in which all a_n have countable character and the E_j are independent.*
*Proof.* (i) Let W_n(0), W_n(1), ... be decreasing, W_n(k) the intersection of the first k + 1 members of W_n. For each j choose e_j in E_j as in the hypothesis, and f_j(n) with W_n(f_j(n)) on one side of e_j, for almost all n. This is the side of p for almost all n, as a_n -> p. Let h dominate all f_j and put V_n = W_n(h(n)). The V_n can be taken disjoint and without p by starting with such neighbourhoods. QED
(ii) Let (f_i : i < omega1) be increasing and unbounded modulo finite sets, f_i >= 2, and (I_i) an independent family of subsets of omega. In omega x omega let
e_i = {(n,m) : m >= f_i(n)} u {(n,0) : n in I_i}. Let X be the Stone space of the algebra generated by the e_i, the finite sets and the columns. The trace of the algebra on a column consists of finite and cofinite sets; so the point a_n at the end of column n has countable character. Each set of the algebra contains almost all a_n or almost none, so (a_n) converges, to a point p in all e_i.
The e_i are independent, by the points (n,0). Let E_j = {e_i : omega j <= i < omega j + omega}. Let V_n be given, and h(n) >= 2 such that (n,m) is in V_n for m >= h(n). If V_n is on the side e_i, then f_i(n) <= h(n), since (n,m) is not in e_i for 1 <= m < f_i(n). If V_n (n < omega) served all E_j, then h would dominate cofinally many f_i, hence all. Contradiction. QED

**Answer to the question on b = c and d = c.**

| | all sequences | sequences with countable families W_n |
|---|---|---|
| b = c > aleph1 | (KP) false | true (C(i)) |
| d = c > aleph1, b > aleph1 | false | true |
| d = c > aleph1, b = aleph1 | false | false (C(ii)) |

**What is left for the programme.** (KP) asks for all aleph1 families at once. 51 needs only the families which are initial parts of a family independent in the last space. The counterexamples use families of coordinates which are disjoint, and nothing shows that such families must occur among the *right* guesses. So this refutes (KP), not the hypothesis of 51.
A replacement has to restrict the families E_j or the sequences. The restriction to sequences of countable type is sufficient under b > aleph1, but by the "point of failure" it seems not to be available over T^omega.

## 4. Propositions 52 and 53

**52.** CORRECT, in ZFC.
* *Bookkeeping.* The block with number n has omega1 steps, and there are aleph1 pairs (e,i) with e < omega1 (n+1), i < omega1. They can be listed so that each is treated at a step above e, when q|e is known.
* *Treatment.* At step g the node q|g is not maximal. If u = u_{q|e,i} extends it, u is longer than g, and the other successor is in T. After this u is no longer an extension of the path. If u does not extend q|g, nothing is needed.
* *Limits.* At cofinality omega the union cannot be a maximal path, by the hypothesis on lengths, so it is a node. The path ends below omega2, since T has no path of length omega2.
* *The end.* The length l has cofinality omega1, so l = omega1 n with n a successor or of cofinality omega1. Every e < l lies below omega1 (m+1) for some m < n, so all pairs with e < l are treated. So q is in no A_{q|e}, e < l; but q is in A_{q|d(q)} as d(q) < l.

The consequence is right: every v above the node s is in the cells of all aleph2 points u with u|d(u) = s.

**53.** CORRECT, in ZFC. Freeness gives clopen K_i as stated. u is in all K_i. The countable family from (★) may be taken clopen and decreasing. Each c_n meets every tail, so i_n exists. y is in all c_n, so in K_{i*}, and in cl{x_j : j < i*}, which misses K_{i*}. The last step (no free sequence of length omega1 gives countable tightness, for compacta) is standard.
The consequence needs less than PFA: property A (countably tight compacta are sequential) is enough.

## 5. Proposition 54

**The inner claim** is CORRECT. The i_d can be taken different, as each i lies in the support of some U^n_x. But neither they nor F_i are used in the contradiction. So this holds:

**Claim'.** *There is d_0 < omega1 such that for each t in V_a with t_n in G^{d_0}_n for all n, the limit of t along m_a is in Z_g.*
*Proof.* Otherwise for each d < omega1 there is t^d in V_a, t^d_n in G^d_n, with limit q^d outside Z_g. Let O, O' be the two sides, so that cl(O) is inside O u Z_g. Almost all t^d_n, n in m_a, are on the side of q^d. For uncountably many d the side is the same, say O, from the same k on. For each n, t^d_n -> s_n as d -> omega1, since G^d_n is the intersection of the first d sets of a base at s_n.
So for n in m_a, n >= k, s_n is in cl(O) minus Z_g, hence in O. So (s_n : n in m_a) is not separated. Contradiction. QED

Claim' is the proposition, with G_n = G^{d_0}_n. The bases are in V_a and d_0 < omega1, so (G_n)_n is in V_a. The second half of the author's proof is also CORRECT (its sequence t is in V_a, as {n : z_n in N} is in V_a), but not needed.
*More general.* Lemma 43 is not used, nor that the clopen algebra lies between Clop(2^{omega1}) and RO(2^{omega1}). What is used: X^a has weight aleph1, all its sequences in V_a converge along m_a, and nothing is doubled from a to g. If X^a has points of countable character, G_n may be {s_n}, and then the proposition only says that the limit of s is in Z_g.
"Separated" must mean that infinitely many s_n, n in m_a, lie on each side.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
