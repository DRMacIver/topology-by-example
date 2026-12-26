# Lean plan: I false with s = b = c = aleph2 and cov(M) = aleph1

Paper: `property-I-7b.md`, `property-I-check-7b.md` (Theorem P). Folder: `lean/TopologyByExample/Forcing/ConvergentCompacta/`.
Marks: **LEAN** = built; **READ** = the library file was opened; **NAMES** = only the header or statement was seen; **EXPECTED** = not checked. Line numbers are guesses
by comparison with neighbouring developments (`Forcing/IndependentSplitting` has 8820 lines, `Forcing/ProperTreeAxiom` about 2300).

## 1. The ZFC part: LEAN

**Principle P (`IndependentSplitting.SequenceFreeNodes`).** For some node system N no sequence of points different from x converges to x, for every x in `N.Space`.
Equivalent forms, all proved:
* `N.Space` has no nontrivial convergent sequence for some N (`sequenceFreeNodes_iff_exists`);
* subsets of omega1 only (`sequenceFreeNodes_iff`): there are injections i(gamma,.) of the countable ordinals into omega and a set g of codes of nodes such that for each branch (s,r)
  every sequence W_j of nonempty *traces* has a countable ordinal in infinitely many W_j. A trace is a subset of omega1 containing every ordinal that it hits.

**No object over omega2 is needed.** The space is the existing `NodeSystem.Space`: points are pairs of functions omega1 -> 2. X_Gamma for the final Gamma (all nodes in, all points long) is this space.
Compactness, no point of countable pi-character, and no beta N if aleph1 < c were already proved for *every* node system. So P + aleph1 < c => not I (`sequenceFreeNodes_imp_not_I`).

**Relation to `IS`.** IS => P (`IS_imp_sequenceFreeNodes`). IS gives property (+) on a club at each x; 7b gives Good only on a stationary set, so IS cannot be expected there.
P is the weakest principle about node systems which gives "no convergent sequence", being equivalent to it.

**Internal form.** `SequenceFreeNodesIn M` with closed sentence, `univ_iff`, `nonempty_consistentWithZFC`. "Trace" is absolute (Delta_0 in the sequence), so finite certificates, needed for IS, are not needed here.

| File | Lines | Content |
|---|---|---|
| `Traces.lean` | 196 | ZFC, no Forcing, no OpenProblems |
| `Universe.lean` | 56 | P => not I, IS => P; imports OpenProblems, stands alone |
| `Internal.lean` | 163 | `SequenceFreeNodesIn`, sentence |
| `Bridge.lean` | 227 | the universe, certificate |

Two proofs are copies for an arbitrary property of branches: `exists_nodeSystem_forall_iff` and `exists_codes_univ_iff`. At integration the older theorems for IS can be derived from them.

## 2. What the last model must satisfy

`SequenceFreeNodesIn M[G]`: a set g of codes such that for all s, r, w in M[G] some gamma is in infinitely many rows of w. By the kappa-chain condition s, r, w are in a stage V_nu; so it is enough:
> (S) for each x and each stage nu containing x: no sequence of V_nu converges to x.

(S) follows from "for every countable elementary M0 with x, w there and each p in M0 some generic q <= p forces Good(M0[G],x)" and Lemma 3. In Lean, Good should be stated for *traces*:
A is a set of nonempty traces at x (subsets of omega1), x in cl(A) means: for each finite F some W in A is disjoint from F; Good: some W in A hits delta.
**Point to settle first:** in the paper y must also not extend x|delta. With traces this is "W meets delta", which is contained in the definition of `Hits`. So the clause disappears.
A clopen c inside a_delta becomes a finite partial function on omega1 (finite information "in W / not in W").

## 3. Iteration

Length kappa inaccessible, countable supports. Block mu (section 8.1 of 7b): (1) Col(omega1,c); (2) S(omega2); (3) H' = Col(omega1,2^{aleph1}) x P(omega)/fin; (4) M(D_mu); (5) Q_T, T = Gamma_mu.
For `CSIterSpec` the five posets are five consecutive stages. The codes g_mu, the ultrafilter D_mu and the sets Gamma_mu must be definable from the stage, uniformly in the name of the generic. This is a cost, not an idea.

| Part | Library | New | Lines |
|---|---|---|---|
| Countable supports, properness, kappa-c.c. | `csIter_isProper`, `csIter_hasKappaCC_of_inaccessible`, `CSIterSpec` (NAMES) | the block as a spec with five definable iterands; stages smaller than kappa | 2000 |
| omega1 kept, kappa = aleph2 = c, small sets appear at stages | done for the supercompact iteration in `PFAModelCore`, for length omega2 in `ProperIteration` (NAMES) | version for kappa and this spec | 700 |
| Collapses | `collapseAleph2Poset`, `collapseAleph3Poset` (NAMES) | Col(omega1,A) for any A; sigma-closed => strongly preserves (Lemma 17, first part) | 500 |
| No new branches | countably closed posets exist; no theorem on branches found | Lemma 17, second part (levels < c); sigma-centred posets add no branch | 500 |
| S(omega2) | one Sacks poset and its iteration, `Forcing/Sacks` (NAMES). **The product was not found** | countable-support product: fusion, proper, Sacks property, continuous reading, c = aleph2 | 1800 |
| Lemma 16 | **No Sigma^1_2 absoluteness found** (the only file which names Shoenfield is a problem list) | see 3.1 | 900 |
| M(D), D Ramsey | plain Mathias, `Forcing/Mathias`; Laver forcing with a filter, `FilterLaver` (NAMES). No M(D) found | poset, pure decision for Ramsey D, dominating real, Laver property, Lemma 7 | 1500 |
| Generic D | fusion for selective ultrafilters is in ZFC (`Theorems/LeafBundle028`, NAMES) | P(omega)/fin is sigma-closed, D is Ramsey, Lemma 19 | 600 |
| Q_T | specialisation is done with finite conditions only (NAMES) | conditions, (k1)-(k4), Theorem 20 | 2000 |
| Theorem P | - | P1, P2, P0, P | 1500 |
| Strong preservation in the iteration (Lemma 6) | limit arguments in `ProperPreservation` and the extension theorem with an extra requirement, `ProperIteration/Extension` (NAMES) | trace sets A*(p), hits, successor, limit | 1200 |
| Lemma 4, bookkeeping of long points | the stage arguments of `IndependentSplitting` | entry stages, the node enters at sup(M0 cap mu) | 1000 |
| b = s = c, cov(M) = aleph1 | Laver property => cov(M) = aleph1, `ProperPreservation/Category` (NAMES) | the Laver property of each iterand; aleph2 instead of omega2-length | 500 |

Sum: about 15000 lines. Hard mathematics: Q_T with Theorem P, and S(omega2) with Lemma 16. Both are independent of the iteration and can be given out first.

### 3.1 Lemma 16 without absoluteness (EXPECTED)
The Sigma^1_2 step finds (sigma,q1) in V_mu'. It may be avoidable: x|delta takes, on the compact set [q0], values read continuously from a real of V_mu', and it always lies in V_mu.
If the function is not constant below any q1, a fusion in V_mu' gives a perfect set on which it is injective; a generic branch then gives a new value of x|delta, not in V_mu, a contradiction.
This needs only "being injective on a coded compact set is kept", a Pi^1_1 statement, that is, absoluteness of well-foundedness. For a countable-support product instead of one Sacks poset the canonical form is more complicated. **To be worked out on paper before anything is formalised.**

## 4. The inaccessible cardinal

**Where it is used:** only in steps (1) and (3), which collapse 2^{aleph1} in every block, so that Gamma_mu has at most aleph1 branches when Q_T is defined. With (1) and (3) over GCH each block collapses aleph2 of its model, so the length cannot be omega2.

**In Lean it costs no hypothesis (EXPECTED).** `exists_ctm : Nonempty CTM.{u}` holds without assumptions, because `ZFSet` satisfies ZFC. `ZFSet.{1}` has an inaccessible cardinal, the cardinality of `Type`.
So reflect "there is an inaccessible" from `ZFSet.{1}` to a countable transitive model there, and copy that model to `ZFSet.{0}` (its members are hereditarily countable). Then the result is a plain `ConsistentWithZFC`, not a relative one.
Needed: a sentence, inaccessibility of univ in `ZFSet.{1}`, the copy. About 400 lines. I found no such copy in the library. The same would *not* give a supercompact cardinal.
On paper the statement stays "consistent relative to an inaccessible cardinal"; pages should say so.

**Can diamond on omega2 over CH, length omega2, replace it? Not in this proof.**
1. In the last model all nodes are in Gamma, so each tree of size and height omega1 is contained in some Gamma_nu up to coding, and sealing gives it at most aleph1 uncountable branches. So the model has no weak Kurepa tree.
   This implies that omega2 is inaccessible in L (otherwise omega1, omega2 are computed correctly in L[A] for some A inside omega1, and 2^{<omega1} of L[A], of size aleph1, has aleph2 branches). So the *conclusion* "each Gamma_nu is sealed with aleph1 branches" needs an inaccessible.
2. Hence a proof with length omega2 must work with some Gamma_nu which has aleph2 branches. For these (k1) and the reduction to T0 are not available: aleph2 branches of a tree of size aleph1 have no disjoint final segments.
3. Diamond guesses names for one long point at a time. What is missing is not a guess, but goodness of *new* branches of an old Gamma_nu that appear at limits of cofinality omega. `property-I-7b.md` (F) and `property-I-7c.md` section on length omega2 stop at this place.
So the question is open on paper, and this plan keeps the inaccessible. It says nothing against models of not I with s = c = aleph2 found by another method.

## 5. Order of work

1. On paper: section 3.1; Good and hits for traces (section 2); the second reading of Theorem P.
2. Parts that need no iteration: (a) Q_T, (k1)-(k4), Theorem 20; (b) S(omega2); (c) M(D); (d) the model with an inaccessible cardinal.
3. Strong preservation: definition, sigma-closed, limit step. Then Theorem P, Lemma 7, Lemma 19 against this definition.
4. The spec, bookkeeping, the last model, `SequenceFreeNodesIn`.
5. Rows. The model has s = b = c = 2^{aleph1} = aleph2, cov(M) = aleph1, h = t = aleph1: cells 2 and 2B. Souslin trees, Q-sets and Borel's conjecture are undecided there, so **no single row follows yet**. This should be settled on paper before step 4.

Recommendation: do not start step 4 before 3.1, the reading of Theorem P and the rows are settled.

## 6. Q_T and Theorem P with colours instead of reals: a shorter proof

The parts of this which are proved in Lean are described in section 7. The argument replaces the real numbers, eps, the k-tuples and the thinning in (k4) of `property-I-7b.md`, and the lists L, e, u of P1. 

**Setting** (in a transitive model V). T is a strict partial order << on omega1, contained in <, with linearly ordered sets of predecessors. (A tree of size aleph1 with countable sets of predecessors has such an enumeration; T^d becomes the ordinal d.) T0 inside omega1 has no uncountable chain.
(Dom) *for each 0 < d < omega1 there is h : d -> [d]^{<omega} such that each t < omega1 has a0 < d with: either all s <<= t, s < d, are < a0; or for all a in [a0,d) the least s <<= t with s >= a lies in h(a).* This follows from a real dominating a model that contains T (h(a) = nodes with number at most the bound at a).
A *demand* u is a finite subset of omega1 x omega. For a partial colouring c of T0 write c _|_ u if c(s) =/= n for all (v,n) in u and s << v. A finite G inside T0 *kills* u if r <<= v for some r in G, (v,n) in u. Free_c(t) = {n : c _|_ {(t,n)}}.
*Condition* p = (c,d,Psi): d < omega1; c : T0 cap d -> omega injective on chains; Free_c(t) infinite for every t < omega1; Psi a countable set of *promises* Z inside omega1 x Dem such that for each finite G inside T0 minus d there are unboundedly many b with some (b,u) in Z, c _|_ u, G does not kill u. Order: c, d, Psi grow.
"Unboundedly many b" replaces "uncountable", so all these notions have bounded quantifiers.

**(k1)** If Z has unboundedly many first coordinates, there is d(Z) < omega1 such that no finite G inside T0 minus d(Z) kills all (b,u) in Z with b large. *Proof without an ultrafilter:* else thin Z so that all u have k nodes, numbered v_0(u),..,v_{k-1}(u). Consider finite sets F of pairs (r,i), r in T0, i < k, killing u when r <<= v_i(u) for some (r,i) in F.
Let n be least such that for some unbounded Z' inside Z and unboundedly many b there is F_b outside b of size n killing almost all of Z'. For each b some (r_b,i_b) in F_b lies below unboundedly many u in Z'. By minimality of n (pass to those u and delete one pair), for all large b' the pairs (r',i_b) in F_{b'} have r' comparable with r_b. Fix i_b = i on an unbounded set and choose b's recursively: an uncountable chain in T0. QED

**(X) Extension.** Let c be a colouring as above with domain T0 cap d, d <= d*, e : T0 cap [d,d*) -> omega injective, r_k = e^{-1}(k), E finite, and for m < omega let W_m inside omega1 x Dem be unbounded, all its u with c _|_ u, colours in a finite B_m, not killed by {r_k : k < m}, and d* >= d(W_m). Then there is a colouring c' on T0 cap d* extending c with
 Free_c(t) cap E inside Free_{c'}(t) for all t, and every W_m satisfies the condition for promises at (c',d*). *Proof.* Choose n_0 < n_1 < ... with n_k outside E and B_0..B_k, n_k in Free_c(r_k), and for every s with e(s) <= k an element of Free_c(s) strictly between n_k and n_{k+1}. Put c'(r_k) = n_k. (If s << t, s >= d, then Free_c(s) = Free_c(t).) QED
*(k2)* follows with W_m = {(b,u) in Z_m : c _|_ u, not killed by {r_k:k<m}, colours in B_m} (pigeonhole for B_m), Z_m enumerating Psi, and d* = K cap omega1 for a countable elementary K containing everything.

**(Reach), replaces (k3).** D is *E-reachable below p* if there are a < omega1 and a countable C inside {q <= p : q in D} such that each demand u with colours in E, nodes >= a and c_p _|_ u has q in C with c_q _|_ u.
 (O) If not, then by CH (colourings enumerated in type omega1) there is an unbounded Z with, for all (a,u) in Z: colours in E, nodes >= a, c_p _|_ u; and for each q <= p in D: c_q _|_ u fails for all (a,u) in Z with a large.
 (R1) If D is dense, it is E-reachable: otherwise add the promise Z of (O) to p by (X), extend into D: contradiction.
 (R2) If D is E-reachable below p by C and D' is E-reachable below each q in C, so is D' below p. (R3) If a finite union of sets D_j is E-reachable below p, so is some D_j (take the union of the demands that refute the D_j). **No loss of eps/4: E stays the same.**

**(k4) Total properness.** K countable elementary, d = K cap omega1, h as in (Dom), K' containing K and h, d* = K' cap omega1, e : T0 cap [d,d*) -> omega fixed at the beginning, x_m an enumeration of K with infinite repetition. Build p_m in K and finite E_m. Step m:
 1. If x_m is a promise of p_m choose a0, B finite with W_m = {(b,u) in x_m : c_{p_m} _|_ u, not killed by {r_k : k<m}, colours in B, all nodes satisfying (Dom) with a0} unbounded (pigeonhole). E' = E_m cup B.
 2. By (k2) in K: p~ <= p_m with d(p~) >= a0 and >= the m-th term of a cofinal sequence in d, and Free cap E' kept at all t.
 3. For D = x_m dense: a >= d(p~), C in K from (R1) for all colours needed: first choose a; then F = h(a) minus a, E_{m+1} containing E' and for each v in F some n >= m in Free_{p~}(v); u = {(v,n) : v in F, n in E_{m+1}, n in Free_{p~}(v)} is in K; choose p_{m+1} in D cap K, <= p~, d(p_{m+1}) <= a, c _|_ u.
    (For this a must not depend on E: (R1) holds with one a for all finite E, as only countably many E exist.)
 So a colour of E_{m+1} which is free at t at a stage with d(p~) >= a0(t) stays free. No thinning of the W_m is needed, because step 2 comes before the choice of a. Finally apply (X) to the union colouring on d, the W_m and d*. This also shows that each dense D in K is met by some p_{m+1} above the lower bound.

**Theorem P.** Points are nonempty *traces* at x (subsets of omega1); A a name for a set of them; Good(K,x): for each A in K of nonempty traces with x in cl(A) (each finite G misses some W in A) some W in A hits d = K cap omega1. "W hits d" is decided by finitely much information in K: eta in W, and finitely many zeta not in W.
 For a clopen c let D_c = {q : q forces A cap c nonempty}. A trace z is E-free for p if D_c is E-reachable below p for each clopen c containing z.
 *(P0)* If p forces x in cl(A), and some clopen U containing x has no E-free z =/= x, then some sequence of nonempty traces converges to x. *Proof.* C_beta = {W in U : beta in W}. By compactness, (R3) and (R2) no D_{C_beta} is E-reachable; let Z_beta be as in (O).
 As in (k4) build p_i in K with d(p_i) -> d, Free cap E kept at all t; and p'_i <= p_i in K in the dense set "for some gamma: A cap C_gamma nonempty", with the demand on (h(a_i) minus a_i) x E; let gamma_i be the ordinal. For each beta some i_beta and unbounded W_beta inside Z_beta have c_{p'_i} _|_ u for all i >= i_beta, u in W_beta.
 If C_{gamma_i} were covered by the w_beta, beta in a finite set E' with i_beta <= i, add the promises W_beta (beta in E') to p'_i by (X) (colours all in E): the result forces A cap C_beta empty for beta in E', by (O), so A cap C_{gamma_i} empty, a contradiction. By compactness there is z_i in C_{gamma_i} outside all w_beta with i_beta <= i. So z_i -> x. QED
 *(P)* In (k4) insert steps for names A in K: with E' of that step fixed, P0 and Good(K,x) give an E'-free z hitting d, hence a clopen c in K containing z whose members all hit d; choose p_{m+1} in D_c cap K against the demand (h(a) minus a) x E'.
 *Internal compactness* (a trace z_i in V) is needed in P0: recursion on omega1, or an ultrafilter in V. Not looked for in the library yet.

**CH** is used only in (O). **Tools found:** `PPointLimit.Model` with `witness`, `sep`, `finite_mem`; `exists_model_list`; `TotallyProper` (`SouslinFree/Countable/ProperStep`); tactic `zfdef`; pattern for a poset with promises: `Forcing/TreePoset` (`Main.exists_free_extension`, `Properness`), its `Stage`/`Iterand` for names.

## 7. The part in Lean

The modules in `lean/TopologyByExample/Wip/SealingTrees` prove, in a transitive model V, the fusion theorem and total properness of the sealing poset (`LowerBound`), and Theorem P in the form of `NameRich.exists_strong` and `exists_totallyProper` (`Strong`). They differ from section 6 in the following points.

* CH is not used. Reach(D,p,E) says that for some a < omega1 every demand outside a with colours in E which p satisfies is satisfied by some q <= p in D of height at most a. The negation gives the set Z of (O) directly by separation.
* (R2) is not needed, since P0 uses reachability only below p itself (`taller` keeps all colours of E free at all nodes).
* P0 needs no fusion: for each a < delta one trace misses all late beta (`exists_trace_not_late`).
* `IsName` is stated for a set of triples (q,(S,R)), and `Selects V T K B` replaces "hits delta" by any family B of boxes. In the poset `tagged` the conditions carry a parameter X, so that a condition in K gives X in K, as `TotallyProper` requires.
* `Families` contains hitting relations H and coherent families of boxes, with `traceSet_traces` (`TraceSet` for the traces of H) and the step from `Catches` to `Selects`. `Tables` treats names in an arbitrary poset: the possible boxes form a ground family (`Coh.coherent`), and coherence is forced (`exists_coh`).

What is missing before the iteration:

1. `Bounded V T`, which is (Dom), from a real dominating a model containing T.
2. `TraceSet`, and that the traces at a branch are not `Vanishing`, from `NoVanishingTracesIn` or from `Catches` applied to tails.
3. A variant of `exists_strong`: for every D in K some d in K above q meets a box of B or has no extension below which D accumulates. Use the dense set of conditions which decide this; its code comes from `exists_section_code`.
4. `IsName` for {(q,x) : Coh and Yes at (X,q)} in the poset `tagged`.
5. The property `TracePreserving`, modelled on `RowPreserving`, and its meaning in M[G] via `genericSubmodel`, with the table of a name as in `LaverHitting.positive_submodel`, for boxes in place of numbers.
6. That the generic colouring makes the tree special. The density of large heights is `exists_taller`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
