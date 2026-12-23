# Property I, check 7d: `property-I-7c.md`, sections 9-12

Second reader, 23 December 2026. First stamp 04:15:59, last stamp before writing 04:24:30 UTC (`date`). Nothing was compiled.
READ: 7c in full; 7b sections 1-10; checks 7b and 7c; `property-I-2.md` sections 2 and 3; `UniverseProperty.I` and E in `Definitions.lean`; the entries Pa, Co, O, E of `universe-properties.yaml`;
the statement of `Theorems/WeakDiamond/Guess.lean`; the headers and definitions of `Forcing/HechlerQSet/{Poset,Separate,Model}.lean`. MEMORY = not looked up. PROVED HERE = mine, **no second reader**.

## 0. Errors first

1. **27(d)/(f), GAP (circular choice of xi).** The Claim is right, but it is used wrongly. The ordinal xi_a belongs to the name a = (j -> n(Z_j)) in the model before M(D) of a *later* block, so it depends on the generic filter there,
   and this filter lies below conditions which were built with xi (through Phi_xi at earlier blocks and through q\*\*, which depends on c_xi). "q can force them below one xi" chooses xi after q, and q after xi. A tower of submodels does not help:
   q\*\*(0) depends on the later parameters, and a perfect set that codes ordinals beyond a model K need not contain K-generic reals. **Closed in section 2 (R2) by an argument without ordinals; the Claim is then not needed.**
2. **27(c), GAP (nodes of type 2).** If v^a(t) lies outside T^d for some a < d, then g_t(a) is undefined, and there can be one step at which t is not controlled and no node of T^d outside N_m' could serve for it.
   (k4) allows this step because it thins outside M; 27(c) claims control at *all* steps. **Closed in section 2 (R1).**
3. Prop. 27 as written is therefore not proved. **With R1 and R2 I find it true.** These are new steps with one reader (me), so its yaml entry stays `checked: false`, as was done for Lemma 21 / Theorem P.
4. Theorem 29, Lemma 28, Lemma 30: no error; small additions in sections 3-5.

| Step | Verdict |
|---|---|
| 27, weak diamond, reduction to the Main Lemma | CORRECT |
| 27 (a), (b) | CORRECT |
| 27 (c), nothing from M in the construction | GAP, closed by R1 |
| 27 (d), the Claim itself | CORRECT |
| 27 (d)/(f), its use for all blocks with one xi | GAP, closed by R2 |
| 27 (e), homogeneity under stronger choices | CORRECT for fixed parameters; restated without xi in R3 |
| Proposition 27 | true with R1-R3; the repair needs a reader |
| Lemma 28 (i), (ii) | CORRECT |
| Theorem 29, all values | CORRECT |
| Lemma 30 | CORRECT |

## 1. Search for contradictions

* *Does the Main Lemma prove too much?* It gives a guessing principle for two colours which depend on reals in a Borel way. Such principles are consistent with c = 2^{aleph1} and give t = aleph1 (Moore-Hrusak-Dzamonja, MEMORY). Here t = aleph1. No conflict.
* *Does it refute the known models with Q-sets?* No. At a step L(F_A) (Theorem 29, HechlerQSet) the generic function must avoid b_z for z in A above d, and whether d is in A is not seen in N. So these steps have no trace that is independent of M, and the Lemma does not apply. The same holds for the creature posets of cell 2B Q.
* *2^{aleph1} = c does not produce a Q-set*; the implication goes the other way.
* *Theorem 29.* An uncountable Q-set with t = aleph1 and cov(M) = c already occurs in `efimov-tower-qset-tree`; new is only O. Cohen reals add Souslin trees, but only at intermediate stages (section 4). ~Co agrees with t = aleph1, since MA(aleph1) gives t > aleph1.
* Table tool, level `paper`: both entries are read and no conflict was reported.

## 2. Proposition 27

**Reduction.** X is in V_mu by the kappa-chain condition; V\* satisfies CH, so 2^{aleph0} < 2^{aleph1} there, and the weak diamond with stationary many guesses holds (Devlin-Shelah, MEMORY; the Lean file has the form with unboundedly many).
The later collapse of 2^{aleph1} does not matter: g, Y and the chain M^Y_d are all in V\*, and only names for later objects are used. This answers the question about a set of size aleph1 that becomes a Q-set later: the witness Y is in V\*, and p_Y, r_Y are a condition and a name in V\*.
c(N,d) may depend on x_d, as x_d is fixed with d. Y = {d : g(d) = 0} gives the contradiction as stated. CORRECT.

**(a), (b).** Sigma-closed steps: a filter chosen from N and the trace has a lower bound for every M. For P(omega)/fin the set A is put into D. Two infinite subsets of A need not be compatible, but only one is used. CORRECT. For a countable model K[trace] a perfect product, respectively a set A, all of whose elements,
respectively infinite subsets, are generic exists by fusion, respectively by the Mathias property (MEMORY).

**R1 (PROVED HERE).** *Every uncountable set Z of k-tuples in N has an uncountable Z' in N such that for each nonconstant coordinate i one of the following holds:*
 (1) *for all a (in the club) and hence for each M with collapse N: v^a(u_i) is in M for all a < d and all u in Z' with u_i outside T^d;*
 (2) *there is a_i in N such that u -> v^{a_i}(u_i) is injective on Z'.*
*Proof.* Work in N, one coordinate after the other. If for the present set some a makes {v^a(u_i)} uncountable, thin the set so that this map is injective; this is (2) and stays true for subsets. Otherwise, for the present set and each a, {v^a(u_i) : u} is countable; it is in N for a in N, so it is a subset of the model. This also stays true for subsets. QED
In case (2) all but countably many u have v^{a_i}(u_i) outside T^d. Then every restriction of u_i which lies in T^d is in T^{a_i}. So when Z is activated, first extend the condition by (k2) to a domain containing T^{a_i} and T^{d(Z')}, with increments below the margin, and add the promise for Z'.
The set Z'' of the members of Z' whose suprema still keep a margin is uncountable, by this promise, and is in N. *After that nothing changes at u_i for case (2).* In case (1) u_i is of type 1, g_{u_i} is defined on all of d, and lies in the model before M(D). So g_{u_i} <= h + n for some n. For constant coordinates the node is put into the domain.
Hence for each Z'' and each finite set E of nodes outside T^d there are an uncountable W inside Z'' and a number n such that no member of W is above a node of E ((k1), as d(Z'') < d) and g_{u_i} <= h + n at all coordinates of kind (1), all u in W. If at all steps after the activation the finite set F contains the nodes outside N_m' with number at most h(m') + n,
then all of W is controlled at all later steps, and no thinning outside M is needed. The rest of (k4), including the last extension to T^{d\*}, is unchanged.

**The Claim in (d).** I checked: a single A' serves all j by a diagonal intersection; the rank falls along end-extensions inside A'; the l-th rank has e-number below the element number |s|+j+l+1, as each element exceeds the function k -> max at the element before; the tree of these descending sequences is finite by Koenig;
at the front the value a(j) is below the next element. B_xi uses |s| also, which the trace knows. CORRECT. The clause on the e-number of rho_j(empty) is not needed.

**R2 (PROVED HERE): the bounding function as one more real.** Replace the parameter xi by an increasing x in omega^omega, chosen after m in the same block. Put Phi(trace,x): the filter for the collapse of Q_T built as in (k4), where every promise in the filter is taken up again at infinitely many numbers j,
the j-th activation uses the thinning R1 for the present condition, and from then on F contains the nodes with number at most h(m') + x(j). The part of the construction before the j-th activation uses only x|j. For every increasing x the result is generic over N[trace] by (k3), and Phi uses only N, the trace and x: **nothing of M.**
*Lower bound on the side of M.* Let A be an infinite set and l a number. In the model after M(D) choose x by recursion, with x(j) in A for j >= l: when x|j is known, the run up to the j-th activation, the set Z''_j and the sets W_{j'} for l <= j' < j are known. So the finite set E_j of nodes needed at the end of (k4) is known; R1 gives W_j and n_j.
Let x(j) be a member of A above x(j-1) and n_j. Then every promise has an index j >= l with x(j) >= n_j, so it is kept by W_j, and the filter has a lower bound in the real Q_T. The finitely many j < l do no harm; they only make later increments smaller. **No ordinal has to be bounded, and nothing about later blocks has to be known.**

**R3: homogeneity, (e) and (f) again.** P\* is the countable-support iteration in V\*, of countable length, along the coordinates in N: products of countably many Sacks posets; Mathias forcing for m, below the set A of step (a); *Mathias forcing for x*; at (a) and (c) fixed functions, at (c) Phi. P\* is proper and depends on N only.
Let q\* be the first condition (in a fixed well-order) that decides the colour, and c(N,d) this colour. Let K be countable elementary with P\*, q\*, N, x_d in K. There is a system q\*\* of functions of the trace such that every sequence obeying it is P\*-generic over K below q\*:
at a successor coordinate take a perfect product, or a pair (stem, A), all of whose elements are generic over K[trace]; at a limit choose along a cofinal omega-sequence conditions of K that are in the generic filter so far and meet the dense sets, and pass below them. (General theory: Zapletal, *Forcing Idealized*, MEMORY.)
*Larger models.* "Every element of this perfect product (every infinite subset of A) is generic over the countable model K[trace]" is Pi^1_1 in a code, and the corresponding statement for all obeying traces is at most Pi^1_2; so both hold in V\*[G]. A subproduct, or a subset of A, chosen there still has only such elements.
*For given M with collapse N* define q coordinate by coordinate: the perfect product of q\*\* read through M; at (a) the lower bound, with A of q\*\* put into D; at M(D) the pair (stem, A); then a *name* x as in R2, for the set A and the stem (of length l) that q\*\* gives at the coordinate of x; at Q_T the lower bound of Phi(trace,x).
By induction q|b forces that G cap M is given by the trace, which obeys q\*\*. At limits, p in M cap P_b is in G if all its restrictions to b' in M cap b are. So q <= p, and the trace is P\*-generic over K below q\*. Whether x_d is in F(r) is absolute, so q forces the colour c(N,d). QED
q\* and q\*\* are fixed before M, x is a name found later, and nothing depends on a later choice: **the circle of item 1 is gone.**

With 24-26 (checked in 7c) the row is 2B, plain, no Souslin tree. *Places to check first:* in R1, that case (2) leaves no later change; in R2, that Phi before activation j uses x|j only.

*The remark on Cohen steps* (end of (e)): plausible by the same argument (a real Cohen over V\*[G_i] is Cohen over a countable model in it; q\*\* fixes only finite parts at such coordinates). Not needed here, and not checked further.

## 3. Lemma 28

(i) Q is in M and countable, so Q is a subset of M, every condition is generic for M, and the paragraph on hits (7b, section 3) applies to a dense set of conditions. CORRECT.
(ii) *Addition:* one may take T0 = 1, replacing A by the name which is A if x is in cl(A), and X minus {x} otherwise. That is needed because the condition T outside M that decides "x in cl(A)" need not lie below a suitable T0 in M; ccc makes every T generic for M.
 K_s is nonempty since finitely many trees with stem s have a common extension with stem s (F is a filter) and A_G is forced to be nonempty. J is F-positive because the successors of s in T0 are in F. For the point z: the ultrafilter contains D' and is nonprincipal, D' is almost inside the successors of s in T', so a j as wanted exists, and T' at s^j is a tree with stem s^j.
 The last step uses that w_gamma is clopen, compact and without x. Good(M,x) gives z in A', c need not be in M, and T has stem t itself. CORRECT.
*Avoiding posets.* If J is not small it has an infinite D with D cap b_z finite for all z in A; for small c the set D cap c is finite, or else it would meet some b_z in an infinite set. So D is almost inside each member of F_A. Finite sets are small, finite unions of small sets are small, and an infinite antichain shows that F_A is proper. So L(F_A) is covered.
*Comparison with Lean.* `HechlerQSet` uses the same notion of small set (`Caught`, `small`), with a side condition for each finite sequence instead of trees, and the same coding by almost disjoint sets of initial segments. It proves preservation of s = aleph1 and of Souslin trees, not of long points. So the Q-set part has a Lean analogue for finite supports, and 28(ii) has none.

## 4. Theorem 29

* *Goodness.* Lemma 16 uses only that the real of step (4) dominates the earlier models, which holds with the new steps in the blocks. Later models add no branch to Gamma_mu, so every long x is in V_mu[(1),(2)] and good there. Cohen steps: 28(i); L(F_A): 28(ii); limits: Lemma 6 of 7b. New nodes given by the Cohen reals enter Gamma at a later stage only.
* *Q_T* needs a real dominating the model that contains T, and CH; the new steps come after it in the block, and step (1) of the next block restores CH. No Laver property is used here.
* *Bookkeeping.* Properness and the kappa-chain condition put each subset of omega1 into some V_mu, which has fewer than kappa of them. L(F_A) is defined in the model where A is handled, and "A is relatively F_sigma" is absolute. So {r_z} is a Q-set of size aleph1. The poset is sigma-centred, so proper.
* *cov(M) = c:* aleph1 codes of meagre sets lie in some V_mu, and a later step adds a Cohen real over it.
* *No Souslin tree.* A tree S of the last model, normalised, is in some V_nu, also if a Cohen real of a block added it. By the induction in 7c-check, section 2, S is inside Gamma_{nu+omega1} and is destroyed by the sealing at that stage. That proof uses neither the Laver property nor the absence of Cohen reals.
* *t = aleph1:* all points of X_Gamma have character aleph1 and no sequence converges, so p = t = aleph1.

| Values | Reason |
|---|---|
| ~BN, C2 | c = aleph2 |
| ~X | 2^{aleph1} = c, by the kappa-chain condition |
| ~D, Hu, Me, M | s = b = aleph2; d >= b, non(M) >= s |
| ~C, ~Co | t = aleph1, so MA(aleph1) fails |
| R, ~Z | cov(M) = aleph2; every set of reals of size aleph1 is then Rothberger |
| ~E | the Q-set |
| O | above |
| ~Pa | d > aleph1: a partition of [0,1] into aleph1 closed sets gives d = aleph1 (MEMORY); the rules of the yaml files also derive it |
| ~I | X_Gamma: no convergent sequence, no point of countable pi-character, characters aleph1 < c |

For `sealed-laver-property-plain` only E is new; the other values are those of `sealed-laver-property-borel`, with ~Co from t = aleph1 and ~Pa from d > aleph1.

## 5. Lemma 30

M(D) is ccc, and the normalisation of section 3 (T0 = 1) applies. S is positive: for B in D and n, a condition (t u s,B') below (t, B minus n) forces a point of A_G into some w_gamma; K_{t u s} meets w_gamma by compactness; and s is not empty as K_t = {x}. U may be taken clopen (a smaller U makes the set larger).
Then some (t,B) forces A_G inside U, some s inside B is in S with y_s outside U, and (t u s, B minus (max s + 1)) is below (t,B). Contradiction. The end is as in 28(ii). CORRECT. It is conditional: no ultrafilter with (\*\*) which avoids dominating reals is given, and the file says so.

## 6. Values

`sealed-cohen-qset` set to `checked: true`. `sealed-laver-property-plain` left at `checked: false`: two steps of the written proof fail, and R1, R2 which replace them have had no second reader. If the author of 7c confirms R1-R3, it can be set. Only the file in `` was edited; the table tool reads the copy in `notes/forcing/universe-principles/`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
