# Report 22: a hostile reading of axioms-11.md (Tr true in cell 4 and in the Q rows)

Reader: parcel `menger-alpha`, not the author. Read: axioms-11.md in full; axioms-8.md, axioms-9.md 2-6, axioms-check-17.md, axioms-check-19.md; Report 8 (axioms-check-8.md) 3.1-3.4, 4a, A.1, A.2;
the Lean files named below, by reading only. No build, no web search.

## 0. Errors

1. **Lemma 2.3 is FALSE as stated, because clause (R1) of Q(T, Y) is too weak.** Counterexample in 2.1. (S1), (S2) and Proposition 2.4 rest on this lemma. *Repair:* a stronger clause (R1*), asked on every branch (2.2). With it the lemma and everything after it hold, by a shorter proof. The poset changes, the entries do not.
2. **2.6 (ii), rounding.** nu_m is rounded to multiples of 2^(-m^3)/(r(m)+1), and the error is multiplied by v(m)^c, where v(m) contains w(r(m-1)+1), which is not bounded by a function of m. The text does not say why the sum of the errors converges. True, because r(m) is large: 2.5.
3. **Lemma 2.3, width of F_n.** The thinned sets depend on the end points of the blocks, and these are chosen outside M. F_n must be the union over all possible blocks: 2.2. Harmless.
4. **2.6 (ii), several names.** The removal at a level treats one name. For infinitely many names the factors need a further weight: 2.5. Harmless.

No contradiction was found (section 1). Proposition 2.4 (b), the point most in doubt, is right once (R1*) is used.

## Verdicts

| Statement | Verdict |
|---|---|
| 1.1 (E) for `fkPoset` | CORRECT |
| 1.2 Proposition N', (0), (N'1), (N'2), (N'3) | CORRECT |
| 1.3 cell 4, power and plain | CORRECT, relative to Theorem T' and Proposition C (Reports 10 and 16) |
| 2.1 Lemma 2.1 | CORRECT |
| 2.2 Lemma 2.2, properness over good models only | CORRECT |
| 2.3 (F1), (F2), (F3) | CORRECT |
| 2.3 Lemma 2.3 | FALSE as stated; CORRECT AFTER REPAIR (2.2) |
| 2.4 Proposition (a), (b), (c), Corollary 2.5 | CORRECT AFTER REPAIR (error 1) |
| 2.4 cell 9, Q rows | CORRECT AFTER REPAIR (error 1) |
| 2.5 fk_w and cell 4, Q rows | CORRECT AFTER REPAIR (error 1); the change of numbers was checked by reading, not by a build |
| 2.6 cell 2B, Q rows | CORRECT AFTER REPAIR (errors 1, 2, 4) |

## 1. Search for a contradiction

* *Two one-sided stages with Y and its complement.* Let l be in Y, l' not in Y, A = graph x_l cup graph x_l', z = graph x_l. D_Y meets the first graph in an infinite set and the second in a finite one; for the complement it is the other way round. A partial function which captures z must be defined on almost all of A, and D_Y covers only an infinite part of the first graph. So no capture follows, and (E) of the two steps does not contradict itself. With the two-sided clause it would.
* *Bounding posets and s.* The argument of 2.4 for s = aleph1 shows that every bounding step keeps "a splits intervals over M". This agrees with s <= d.
* *fk_w adds unsplit reals and keeps cov(M) = aleph1; Mathias forcing does the same.* No conflict.
* *Q-sets.* In the Q rows 2^aleph1 = c = aleph2 over L. In cell 2B the Q-set is not of strong measure zero, as 2.6 proves, so Z and ~E do not clash.
* *Rules.* I closed each of the ten value strings under the checked rules (`tools/universe_rows.py`, stage `paper`): no contradiction. All values except C2 follow from the row and Tr; C2 holds since the iterations have length omega2 over CH.

## 2. Details and repairs

### 2.1 Lemma 2.3 fails for (R1)

(R1) asks for l in Y: above every node there is *some* node of a length j in T with a label d such that x_l(j) is in u_d. Let T = omega, l in Y. Build p from the full tree. Let the least label in the label set of a node be its *first* label. At each node t which is not reached from its predecessor by the first label, thin the label set so that x_l(|t|) is in no u_d (one unit of norm). Leave the label sets of the other nodes alone.
Then p is a condition: above any node take the successor by its first label; there x_l is possible. The norms tend to infinity, and (R0) holds since the only point which can be fixed at level j is x_l(j) or one of finitely many points outside the coordinates in question (for l' different from l, x_l'(j) differs from x_l(j) for almost all j).
Let H say "the label set does not contain the first label of the node in p". Each creature of norm n + 1 contains one of norm n with H (`System.remove`). Suppose p' <= p has H at all late nodes. Then on p' no late node is reached by a first label, so x_l(j) is in no u_d at any late node, and (R1) fails for p'. So p has no extension as claimed.
The slip in the proof is "in each block, above each node, one level at which x_l(j) is kept possible": the node given by (R1) may itself be cut off by the thinning of the levels below it. This matters: in (S1) and (S2) one thins for just such properties H.

### 2.2 The repaired clause and lemma (PROVED HERE)

Say that x_l is *possible at* a node s of p, |s| = j in T, if x_l(j) is in u_d for some label d of s.

**(R1*)** For l in Y: every branch of p has infinitely many nodes at which x_l is possible.

The full tree satisfies it. By Koenig's lemma it says: for each m there is m' > m such that each branch has a node of length in [m, m') at which x_l is possible. It passes to the part of p above a node. It is kept when conditions below the parts of p above finitely many nodes of one length are glued (`Decide.lean`, `exists_glue`): a branch of the glued tree is a branch of one of them. (The stronger demand "at infinitely many levels at every node" is not kept by gluing, and so would not do.) It implies (R1). The generic D still meets graph x_l in an infinite set for l in Y, by going to a node where x_l is possible and choosing the label.

**Lemma 2.3*.** With (R1*) in place of (R1), Lemma 2.3 holds.
*Proof.* Let M be good, containing p, a and H, delta = M cap omega1, and delta = {l_0, l_1, ...}. H is given blockwise: for a block [beta, beta') of levels it speaks of label sets at these levels and may depend on beta'. For each n choose in M a level m_n and, for each block beginning after m_n, label sets at the nodes of p in this block, in two steps.
First, at *every* node s of length j in T and for each l in a cup {l_0, ..., l_n}: if l is not in Y, omit x_l(j); if l is in Y and x_l is possible at s, prescribe that x_l(j) is in u_d. For late j these points are pairwise different, their number is at most half of the place parameter, and no sign contradicts a fixed point (by (R0), and by the definition of "possible"). This costs one unit (`Creature.thin`). Second, pass to sets with H.
Let F_n(j) be the set of the points fixed at level j by these sets, for *all* blocks [beta, beta') with beta <= j < beta', where beta' = f_n(beta) for a function f_n in M. So F_n is in M and has width at most (j+1) nodes(j) j C(j) <= w(j)^2. As M is good, F_n(j) and K^delta_j are disjoint for j >= j_n.
Outside M take a partition of a final segment of omega into finite runs of blocks such that the n-th run begins after m_n and j_n, and use the n-th choice on the n-th run. (By the usual greatest exponent argument, `exists_uniform` in `Thin.lean`, the norms still tend to infinity.) Let p' be the tree obtained.
(R0): for l < delta, l = l_e not in Y, x_l is omitted at all nodes from the e-th run on; for l >= delta, x_l(j) is in K^delta_j for almost all j, so it is not fixed. (R1*): a branch of p' is a branch of p, so it has infinitely many nodes at which x_l is possible in p. For l = l_e < delta in Y it is still possible in p' at those from the e-th run on; for l >= delta it is possible at almost all levels in T, being not fixed. QED

In place of fronts one simply prescribes at every node where the point is possible. This also makes the choice definable in M.

### 2.3 (F1), (F2), (F3)

* (F1). By `Creature.dense` and `Uniform.lower` a creature at level j has at least labels(j) 2^(-jC(j)-1) C(j)^(-2j) members. jC(j) + 2j log C(j) is far below L_j (as log L_j is about 2^B/(j+2) with B = 8(C(j) + m_j) + 16). So its part in the set of *all* labels is at least w(j)^(-1/2). This is the form used in 2.4: labels to be removed are at most labels(j)/w(j)^2, so at most a part 1/w(j) of every creature.
* (F2). If a pattern on b >= 1 points has less than 3/4 of its share, the other 2^b - 1 patterns on these points have together more than 1 - (3/4)2^(-b), so one has at least 2^(-b)(1 + 1/(4(2^b - 1))) >= 2^(-b)(1 + 2^(-i-2)) for b <= i. The uniform error is 2^(-i-6) on both sides, so near-uniformity costs less than 1 + 2^(-i-4), and (1 + 4y)/(1 + y) >= 1 + 2y for y = 2^(-i-4). So the increment of `exists_evenlyRich` is available with the same number of steps. Checked by exact arithmetic for i < 40.
* (F3). 3/4 2^(-b) - 2^(-i-3) >= 2^(-b)/2 for b <= i. `EvenlyRich.fixed_subset` needs i >= 1. A subset has at least the fixed points of D1, so they are the same. The density changes by a factor below 2 <= C^2.
* Place parameter i at the i-th level of T: `Fit i C` follows from `Fit j C` (the bound is monotone in j), `Uniform` with j gives `Uniform` with i, and i C <= patt(j).

### 2.4 Proposition 2.4 (b), the fusion

I tried to break it at the following places; it holds in each, with (R1*).

* *Uniqueness.* Let y force 0 and y' force 1. Prescribe "omitted" for the points of both (one unit; at most 2|a| points, none fixed in, all with the same sign), then colour from level N(j) down to n with the three values 0, 1, undefined (one unit at each node, since each label set is coloured once). All nodes above u then agree on a value v. If v is not 0, y does not force 0; otherwise v is not 1 and y' does not force 1. The loss is at most 2, within the allowance of 4. (R0) and (R1*) play no part, since only finitely many levels are concerned.
* *e_u is in M.* It is defined from the candidate C_i^(n), u, e', |a|. The points x_l(j') do not occur in it. For one fixed n there are infinitely many j, and their levels N(j) are unbounded; this is allowed, since (A, z) escapes M for each n separately and only one j is used for each u.
* *Late n.* A promise may contain x_l(j') only if this point is not fixed in by the candidate for all j' in T with n <= j' < N(j). As F(j') contains the fixed points of *all* candidates with n <= j', and F is in M, this holds for n beyond a bound which depends on a only.
* *All later requirements.* The thinned sets are finite objects at the levels in [n_i, n_(i+1)); the next condition C_(i+1) is again in M and has the unthinned nodes of C_i below n_(i+1). So promises do not accumulate.
* *Every l is served.* l in delta minus Y, and l in [delta, delta') minus Y: omitted at all levels from the step on at which l is among the first i (at the thinned levels by the promise, at the others because x_l(j') is not fixed by C_i; for l in delta the candidate omits it). l in delta' cap Y: by (R1*) for C_i and Koenig's lemma one can choose n_(i+1) so late that every branch has, after the thinned levels, a node at which x_l is possible; there only tiny removals are made, and a possible point is in at least a quarter of the labels.
  l >= delta': all choices can be made in M', which contains M, (A, z), K, x; so q is in M', the points fixed by q form a slalom of M' of width at most w^2, and it misses K^(delta') at almost all places.
* *Goodness of M[G].* The bound for nu_j(K_j) is a bound for sets of labels of C_i of size at most labels(j)/w(j)^2; by (F1) this is tiny in D'(s). Before the tiny removal D'(s) must be made as in (F2) (one more unit), and the removal costs one unit by (F3). The norms 2i + 20 suffice.
* *(c).* The sequence of candidates is an omega-sequence of members of M in M[b], and a Souslin tree adds no new such sequence. Correct.

*Good models only.* P_gamma itself is proper in the usual sense: by (N'2) for goodness, each countable M in V which contains the tower and P_gamma has generic conditions. CH at the stages and the aleph2-chain condition use only such M. In Theorem T' the models M in W = V[G_xi] have to contain finitely many given sets, so they may be taken good. Silver and the posets with (L_w) keep M good for *every* M-generic condition, since the captures are dense in M; this is what Claim 1 needs for f1 cup chi_b and its extensions.
Claim 2 works with transitive models N' and uses no goodness. For random forcing almost every point is good, and only positive sets are used in Step 2.

### 2.5 Cell 2B, part (ii)

*Rounding (error 2).* r is a Mathias real over a model containing j -> w(j). So r(m) >= w(r(m-1)+1)^m for almost all m. The error at the point t(m) is at most 2^(-m^3)/r(m) <= 2^(-m^3) w(r(m-1)+1)^(-m). Multiplied by v(m)^c = 2^(cm^2) w(r(m-1)+1)^c it is at most 2^(cm^2 - m^3) for m >= c, and the sum converges. The number of values, about (2^(m^3) r(m))^(r(m)+1), is far below C(r(m)+1), which exceeds an iterated exponential of height r(m)+1 of 2^(k_(r(m))).
*Several names (error 4).* For the e-th name use the bound 2^(i+m+e+6) h_m(s) in place of 2^(i+m+6) h_m(s). The labels removed at the i-th level are at most the part sum_(m,e) 2^(-i-m-e-6) <= 2^(-i-4). For each e the growth is at most 2^(c_e m^2 + c_e). h_m is the iterated mean over the label sets, so that h_m(s) is the mean of the h_m(s d); then Markov's inequality applies.
*No accumulation over the fusion.* At step i + 1 the means are taken anew in the candidate C_(i+1), for m with r(m) >= n_(i+1), and are bounded by v(m) times the mean over all its nodes; for smaller m nu_m is read at nodes of length at most n_(i+1), which were treated before. So for each m only the levels of one step count. Correct.
*(i).* lambda^s is in M; for each eps it has finitely many atoms of mass above eps, so each atom is in M. The pieces of the partitions A_i are clopen and separate points, so they generate the topology, and lambda^s(piece of x) tends to 0. For fixed i, nu^(s,k)(z_x(k)) is at most the mass of the piece of x in A_i. So nu^(s,k)(z_x(k)) -> 0. The bound v(m)^(-m) depends on the stem s only. Every infinite subset of a Mathias real which is generic over M is generic over M, so the diagonal thinning outside M is allowed. Correct.
If X appears at stage eta and r is added at a later stage eta', read V[G_eta'] for W.

### 2.6 Section 1, and fk_w

* *(E) for `fkPoset`.* `exists_decision` (FiniteNorm/Model.lean) keeps the stem and allows any finite number of values. `exists_decided_fusion` (Decide.lean) asks, for each stem t, for a condition of K with the same stem t in D(i, t); D need only be definable in the large model, so it may mention A and z. `IsFusion.exists_node` gives the last step.
* *(N'1).* In (L) the values before l are decided by r_l, so the captured sets may be taken as one point there. In (B) the mean over r_l of the tail is a tail of S for the weight b with a factor j + 1. In (N'2), successor: if L is finite, r_l|d decides nu^i up to l only for l < L, and this is all that is claimed. Correct.
* *fk_w.* I listed all occurrences of `Num.P` in FiniteNorm: Norm, Merge (`nor_pairs`, the comparison of powers, and 1 <= P), Count (`few_values`: 2(w+1)e <= log of the bound, and 1 <= P), Definable (the bound is a primitive recursive function), Localize (the class of widths), Numbers (`size_pow_le`, through C^(6r+6) <= m_j). All hold for w(j) = 2^(L_j): m_j <= 2^(L_j) and 2(j+1)e <= L_j for e <= j (j >= 1; for the finitely many small j choose the base late), and w is primitive recursive. Bounding, Real, Souslin and Unbounded do not mention P.

## 3. Values

All ten entries of axioms-11.md section 3 stand. b = aleph1 gives ~O1, ~OC in cells 4 and 9 (rule O1 => Hu; OC gives b = aleph2); in cell 2B neither is claimed. Plain rows of cell 4: Proposition C, and the list in axioms-check-16.md 3.3. They are entered in values-axioms.yaml with `checked: true`.

## 4. Not checked

Theorem T' itself beyond what Reports 10 and 16 say; that Miller forcing has the Laver property and is almost bounding, and that countable-support iterations of almost bounding posets keep the ground reals unbounded (published theorems, quoted from memory by the author and by me); the Lean statements beyond those named. Nothing here is built in Lean.

## 5. Log (`date`)

04:08:55 start, first reading of axioms-11.md and the background. 04:10:11 second reading with the Lean files. 04:12:23 FiniteNorm. 04:12:43 Report 8, 4a. 04:14:24 value strings. 04:15:18 arithmetic of (F2), (F3) and of the exponents. 04:16:31 written.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
