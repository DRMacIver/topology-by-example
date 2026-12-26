# Second reading of `property-B-7.md` (fan guessing over s = aleph1)

Independent reader. [7] = `property-B-7.md`, [2] = `property-B-2.md`, [MHD] = Moore-Hrusak-Dzamonja. "Read" means that I opened the place named; "memory" means that I did not. No Lean was built and nothing here is formalised. Clock: first reading of `date` 23 Dec 2026 03:30:37 UTC; last one before writing 23 Dec 2026 03:40:18 UTC.

## 0. Verdicts
| item | verdict |
|---|---|
| 1.1 FG => non(M) = cov(M) = cov(N) = aleph1 | CORRECT |
| 1.2 FG+ => diamond(non(M)) => Souslin tree | CORRECT, given [MHD] 4.7 (memory) |
| 2.1 E is a poset, generic e_d has (J), B, slow widths, existence of V | CORRECT; two details to state (section 2) |
| 2.2 definition of "keeps guesses" | **CORRECT AFTER REPAIR**: as written it is too weak for 2.4, in two ways (3.1) |
| 2.3 tail lemma | CORRECT, also for sequences of sets |
| 2.4 iteration theorem | **CORRECT AFTER REPAIR** (3.1, and the passage to quotients, 3.4); full proof in 3.4-3.5 |
| 2.5 a run of V captures in V[G] | CORRECT, with the repaired definition |
| 3.1 Sacks, Silver, Miller | CORRECT AFTER REPAIR (small: the two nodes must be made incompatible) |
| 3.1 partition posets (one family) | CORRECT |
| 3.1 poset with promises, the families | **FALSE as written, repaired**: the union of the families need not be nowhere dense in q. Each family must first be cut down to its tree (4.3) |
| 3.1 note "finite splitting would not do here" | FALSE as a general statement; not used (4.4) |
| 3.2 Souslin trees of V as iterands | **GAP** (section 5). Not used in 3.4 |
| 3.3 collapse | CORRECT |
| 3.4 cell 12, power T and plain T | CORRECT with the repairs above; the rows are exact (section 6) |
| 4.1 the poset R does not keep guesses | CORRECT |
| 4.2-4.4 | outlines and guesses; not refereed |

No contradiction with a known fact was found. The rules `FG => ~R`, `FG => ~M` and the two variants for cell 12 stand.

## 1. Section 1 of [7]
**Test for a contradiction.** FG holds under diamond and in the Miller models (Lean, `fanGuessingIn_miller`, read). Both have cov(M) = non(M) = aleph1 (the Miller profile is in the same theorem). In the Miller model cov(N) = aleph1 as well (memory). No conflict.

**1.1: CORRECT.** Checked against `Guessing.lean` (read).
* The forbidden pair (0, empty) excludes every y, since the part of y below 0 is empty. For n >= k the pairs (j,z) with <k,r> < j and <k,r> not in z exclude y exactly if <k,r> is not in y. So "admitted" is as claimed.
* A reading at d uses only ordinals below d. The function g in the principle can be chosen so that every d obtained is above omega. Then f and u are read completely.
* (a) The hypothesis of the clause `event` holds with r = h(k), n = k. So for infinitely many k the guess has second member h(k). The aleph1 functions k -> second member of S_d(k) therefore meet every h infinitely often. That this gives non(M) <= aleph1 is Bartoszynski's characterisation (memory).
* (b) The clause `narrow` at d itself says: for almost all k, if k <= n_k then 2^(2^|V_d(n_k)|) <= k. By `event`, k <= n_k for infinitely many k. The set Z_d is covered by |V_d(n)| basic sets of measure 2^(-n), for each n. Along those k this is at most 2^(-n_k) log log k, which tends to 0. So Z_d is closed and null, hence nowhere dense. Each u is in Z_d for a d at which f and u are guessed, so both f and u are needed in one application, as [7] has it.

**1.2: CORRECT.** Consequence worth recording: by 2.5 the sequence S_d, d < omega1, is Cohen over N[G][e_d]. So V[G] satisfies diamond(non(M)) and has a Souslin tree, for *every* iteration to which 2.5 applies. This agrees with cell 12 T, and it is the reason why 4.1 is right.

## 2. Section 2.1 of [7]: CORRECT
**Test.** A generic e_d could violate (J) if the promises were only asked at the last stage. They are asked of every k whose finite set enters the new interval, so this does not happen.

*Details to state.* (i) In E, the numbers r_{x'}(k), s_{x'}(k) are computed with e', not with e_{x'}. A finite change of e changes L(N_k) for finitely many k only, so (J) does not notice it. (ii) When x is raised, h must exceed both values, of e and of e_{x'}, at each of the finitely many places below x where they differ, and N_k for all k below the threshold m.

*Transitivity.* Let c'' <= c' <= c, S a system in s, and L_{e''}(N_k) meet [x,x''). If it meets [x',x''), the bound for (c'',c') holds with i' >= i. Otherwise L_{e''}(N_k) = L_{e'}(N_k), which meets [x,x'). Then s is the same number at x' and x''. For p in X_{x''} each member of M^k_{x'}(p|x') is in M^k_{x''}(p): a point q of X_{x''} that extends the trace restricts to a point of X_{x'}, and the coordinates to be compared are the same. So r_{x''}(k) >= r_{x'}(k).

*Raising x to x'.* Put e' = e on x and e' = max(e_{x'},h) on [x,x'). If L_{e'}(N_k) meets [x,x') then N_k > h, so k >= m, where from m on the finitely many systems satisfy at x' the bounds for i with e_{x'}. By (ii) L_{e'}(N_k) is contained in L_{e_{x'}}(N_k). Fewer coordinates have to agree, so r does not decrease and s does not increase.

*(J) at d.* Let S be a system announced before d and i given. Some condition (x,e,s,i) of the filter has S in s. As e_d >= i' on [x',d) for conditions with arbitrarily large i', e_d is finite-to-one. Let L(N_k) not be contained in x. Choose a condition (x',e',s',i') of the filter below the first one with L_{e_d}(N_k) contained in x'. There the bounds hold with e', and they pass from x' to d as in the proof of transitivity. If L(N_k) is contained in x, use (J) at x. So for almost all k the bounds for i hold. Systems announced at d satisfy (J) by r_d(k) >= k, s_d(k) = 0. QED

*Size and definability.* E has aleph1 conditions, and E cap N consists of the conditions with x < d. It uses X_{x'}, e_{x'} and the systems for x' < d only. So B|d is defined from the run below d. The response S at d is a sequence of pairs of fans of stage d; these form a countable set of N[e_d].

*Slow widths and V.* If w_0, w_1, ... are slow and W^i has width w_i, there are n_0 < n_1 < ... with w_0(n) + ... + w_j(n) <= f_d(n) for n >= n_j. Let V_n be the union of the W^i_n, i <= j, for n_j <= n < n_{j+1}. So V exists. The function log log f_d is slow and unbounded.

*The correction "slow width" of [7]* is needed. It is not enough as formulated; see 3.1.

## 3. Sections 2.2 to 2.5 of [7], with the proofs written out
**Test.** By 1.1, posets which make non(M) or cov(M) large must fail the criterion. Cohen forcing: no finite condition forces b to be generic over N[c]. Laver forcing: the fusion may not skip levels above the stem, so the nodes cannot be extended to meet E_j. Wide trees: at a node with f(n) successors the interpretations at one node form a set of size f(n), which is not slow, so the tail lemma does not apply. These are the places where the proof should break.

### 3.1 The definition: two repairs
1. **The base model.** In 2.4 the definition is applied in V[G_a] to N[G_a]. Its text then takes the widths from N[G_a][b], which [7] itself shows to be wrong. The widths must come from N_0[b], N_0 = N cap V, V the ground model of the run. So the definition needs the pair (N_0,N).
2. **Sets, not only reals.** In 2.4 a name z_n of a slow sequence gets its bound m at stage n, and the bound has to survive all later stages. Definition 2.2 preserves bounds of *reals* only. So clause (d) must speak of slow sequences of sets. A real is the case of width 1.

**Definition.** V is the ground model with its run; W = V or W = V[G_a]. A *pair* is (N_0,N) with N_0 in V countable, N_0 elementary in H(theta) of V and containing the run, N = N_0[G_a] elementary in H(theta) of W, N cap V = N_0, d = N cap omega1. Let b be B-generic over N. A *slow name* in N is a Q x B-name Y in N of a sequence of sets Y(n) of functions from L_d(n) to 2, |Y(n)| <= w(n), where w is in N_0[b] and slow. For a sequence X of sets write X <_m V if X(n) is contained in V_n for all n >= m. *V covers (N_0,N)* if |V_n| <= f_d(n) and each slow sequence X in N[b] (width in N_0[b]) has some m with X <_m V.
A *state* is (p, (p^k,u^k)_k, Y_i, Y_i*, m_i : i < l): p in Q cap N; p^k <= p decreasing in Q cap N, u^k decreasing in b, the sequence in N[b]; (p^k,u^k) forces Y_i(n) = Y_i*(n) (and decides L_d(n)) for n < k; Y_i* in N[b]; Y_i* <_{m_i} V.
**Q keeps guesses** if for each pair with Q in N, each b, V as above and each state there is q <= p with: (a) q is (N,Q)-generic; q forces (b) b is B-generic over N[G]; (c) V covers (N_0,N[G]); (d) Y_i <_{m_i} V for i < l.

### 3.2 Lemmas
**(D)** *Let p be in Q cap N, D in N dense in Q, E in N a Q-name of a dense subset of B. Some p' <= p in D cap N and u in b satisfy: p' forces u in E.* The set of the u for which some p' <= p in D forces u in E is in N and dense in B: below u_0 take a condition below p which decides a member of E below u_0, then go into D. So b meets it.
**(I)** *Below each p in Q cap N each finite list of slow names has an interpretation*, that is a sequence as in the definition of a state (without the bounds). In N[b] choose (p^{k+1},u^{k+1}) below (p^k,u^k) deciding the next level. This is possible by (D). There are finitely many possible values at each level.
**(T) = 2.3.** *Let X^k, X* be slow, (X^k)_k in N[b], all of width w, X^k(n) = X*(n) for n < k, X* <_m V. There is an infinite set A in N[b], which depends only on b, such that X^k <_m V for all but finitely many k in A.* Let g in N_0[b] be slow and unbounded; A = {k_0 < k_1 < ...} with at most g(n) members <= n. The union U(n) of the X^k(n), k in A, k <= n, has width g w, which is slow and in N_0[b]. So U <_{n_0} V for some n_0. Let k in A, k >= n_0, n >= m. If n >= k, use U. If n < k, use X*. QED For finitely many sequences the same A serves.
**(P) Pushing a state.** *Given a state, j, D, E as in (D) and a further slow name Z, there is a state with p' <= p^j, p' in D, p' forcing some u in b into E, the same Y_i, m_i, and Z with some bound.* In N[b] choose for each k >= j a p'_k <= p^k by (D), and by (I) an interpretation of the Y_i and Z below p'_k. Its value Y_{i,k} agrees with Y_i* at the levels n < k, as p'_k <= p^k. By (T) one k has Y_{i,k} <_{m_i} V for all i < l. The value of Z for this k is covered by V, from some m on. QED

### 3.3 What (a) to (d) mean at the end
If a filter G contains, for each j, a condition p_j from a state with p_j in D_j, p_j forcing some u in b into E_j, each slow name Z_j occurring in the states from j on with a fixed bound, and p_j deciding the first j levels of the names present, then (a)-(d) hold for G. For (c), (d): the value of Y_i at n is that of the state j > n, so it is contained in V_n if n >= m_i.

### 3.4 Restricting a state to an initial segment
Let c < e < a, let P_{c,a} be the quotient in V[G_c], and let a state for P_{c,a} at N[G_c] be given. In N[G_e][b] let K be the supremum of the k with p^k|e in G_e. If K is infinite put Y_i^e = Y_i*. If K is finite let Y_i^e be the value of the first interpretation (in a fixed well-order of H(theta), which is in N) of the Y_i below p^K in P_{e,a}.
Then Y_i^e is given by a P_{c,e} x B-name in N[G_c], it is slow with the same width, and Y_i^e(n) = Y_i*(n) for n < K. Replace u^k by a member of b which also decides the first k terms of the sequence (p^j,u^j,Y_i*|j). Then (p^k|e, u^k) forces Y_i^e(n) = Y_i*(n) for n < k. So (p|e, (p^k|e,u^k), Y_i^e, Y_i*, m_i) *is a state for P_{c,e}*. If G_e contains p|e and Y_i^e <_{m_i} V, then in V[G_e] the interpretation just chosen (or the sequence p^k itself, if K is infinite) makes the Y_i, with values Y_i^e, part of a state for P_{e,a} below p.
This passage is missing in [7]; "take interpretations below p^k(a)" does not say why the bounds hold at the later stage.

### 3.5 Theorem 2.4
*Claim: for c <= a, P_{c,a} keeps guesses in V[G_c].* Induction on a.
*Successor a = e+1.* Restrict the state to e by 3.4. The induction hypothesis gives q_e in P_{c,e} with (a)-(d), in particular Y_i^e <_{m_i} V, and (c) says that V covers (N_0,N[G_e]), with widths from N_0[b]. By 3.4 there is a state for Q_e in V[G_e]. Apply the hypothesis on Q_e and take a name for the condition obtained.
*Limit a.* Let c = a_0 < a_1 < ... be cofinal in N cap a, D_n the dense sets of P_{c,a} in N[G_c], E_n the names of dense subsets of B, Z_n the slow names. Build q_n in P_{c,a_n} with q_{n+1}|a_n = q_n, and P_{c,a_n}-names of states sigma_n for P_{a_n,a} with conditions p_n in P_{c,a} cap N[G_c], p_n|a_n in G_{a_n}. In V[G_{a_n}], with q_n in the filter: b is generic over N[G_{a_n}] and V covers (N_0,N[G_{a_n}]). Push sigma_n by (P), with j = n+1, into D_n and E_n, adding Z_n. (D_n is a dense set of P_{c,a}; its trace on the quotient is dense, and the condition found is in N[G_c], since q_n is generic.) Restrict the new state to a_{n+1} and apply the induction hypothesis to P_{a_n,a_{n+1}}. This gives q_{n+1} and, by 3.4, sigma_{n+1}. Let q be the union of the q_n. Its support is countable. For G containing q all p_n are in G: p_n|a_m is in G_{a_m} for m >= n, as p_m <= p_n, and the support of p_n is contained in N cap a. Now use 3.3. The same proof serves for cofinality > omega, where a_n is cofinal in N cap a. QED

### 3.6 Theorem 2.5: CORRECT
**Test.** The theorem gives a Souslin tree and s = non(M) = cov(M) = aleph1 in V[G]; all known models of its hypotheses (Sacks, Miller, promises over diamond) have these.
* *No circle.* The response at d depends on the guessed structure N' only. Whether P keeps guesses is asked after the run is finished. E, B|d and f_d are computed in N'[b] from the run of N', which is the run below d when the guess is right.
* *Coding.* P has length omega2, so N_x is not a subset of omega1. The union of the chain has size aleph1. A bijection of omega1 with it turns the structure into a subset of omega1, and for club many d the part below d codes N_d. So the guess is the collapse of N_d for stationarily many d.
* *The point.* x' is a name of a point of K; n -> {x'|L_d(n)} is a slow name of width 1. It has an interpretation below p by (I), and a bound m since V covers. For n < m the bound f_d(n) is raised to 2^{|L_d(n)|}. In [2] 2.5 only large k matter, so this is harmless.
* *The sequences.* D^0|d and D^1|d are in N[G]. X_d is coded in N[e_d]. By [2] 2.2, applied in the collapse of N[G][e_d], fans of each index exist. "D realises F" is arithmetical: H contains t if infinitely many restrictions of points of D extend t. So the S which agree infinitely often with such a pair form a comeager set coded in N[G][e_d]. By (b) S is Cohen over N[G][e_d].
* *Club.* q is generic, so d is in C.
* *Absoluteness.* r_b(k) and s_b(k) depend on restrictions of X_b to finite sets. The steps b+1 are given by codes. So the run is a run in V[G], and 2.4.1 and 2.7 of [2] apply there. omega1 is preserved, as P is proper.
* *The library's principle.* `IsCapturing` (read) asks: K closed and not empty; for y and a function g some d closed under g captures the first d members of y (2.4.1 of [2], for D^0 = D^1); and no point is determined below a countable ordinal (from x|d in Z_d, X_{d+1} containing both extensions). All hold. So `CapturingPrinciple` holds in V[G]. FG itself is not proved, as [7] says.

## 4. Section 3.1 of [7]
### 4.1 Sacks and Silver
*Sacks.* "Take the two new nodes below p^k and p^k'" is not enough: p^k' <= p^k, and the two nodes may be compatible. **Repair.** In N[b] choose for each k two incompatible cones of p^k and push each of them (choice by (D), interpretation by (I)). By (T) one k is good for both, with all names present. So a state at a node has two incompatible successor states, with stems as long as one likes. The fusion of the 2^j states of level j is a condition q. By 3.3 it is as required.
*Silver.* A state at level j has a condition p, free places a_0 < ... < a_{j-1} and *one* sequence (p^k,u^k), the p^k keeping these places free, such that for each pattern t in 2^j the condition p^k with t filled in decides the first k levels, with value Y_{i,t}* <_{m_i} V. For each k let a^k be the next free place of p^k. Treat the 2^{j+1} patterns one after the other, each time extending the common part, to meet D_j and E_j, and then build a common interpretation in the same way. The values agree with the old ones below k. By (T) one k serves for all patterns.
### 4.2 Miller forcing: fan states
A *fan state* at a node: p_s in N; conditions p_{s,n} <= p_s in N, n < omega, on pairwise disjoint pieces (for Miller: the cones at infinitely many successors of the stem); u_n in b; the sequence in N[b]; (p_{s,n},u_n) decides the levels < n of the names Y_i, with value Y_s*(i)(n'), and Y_s*(i) <_{m_i} V.
*From a state to a fan state.* For each k, in N[b]: p'_k <= p^k by (D); its pieces; in each piece a condition which decides the first n levels; by compactness an infinite set of n on which the decisions converge; renumber. The limit agrees with Y* below k. Apply (T).
*From a fan state to its successors.* For each n, in N[b], do the same below p_{s,n}: meet D, E, add Z, take pieces and a limit. The limit agrees with that of s below n. By (T) infinitely many n are good. **Keep these n and drop the others.** V is used only here, so q is not in N[b], as it should be.
The set of all the pieces kept is a superperfect tree q. Each generic branch passes, for each j, through one node of level j. So 3.3 applies.
### 4.3 The poset with promises
**Test.** The poset keeps the Souslin trees of the ground model and has the Sacks property (Lean: `souslin_iteration`, `slalom_iteration`, read as used in `JointProfiles/NoPartition.lean`). This agrees with section 1.

**The error.** Let p_s = (T_s,F_s). [7] takes the union of all F_s and says that for C in F_s cap N "the conditions whose set misses C are dense". They are dense only *below p_s*. A condition p_{s'} on a piece disjoint from T_s has not promised to avoid C, and C may contain all of T_{s'}. *Example:* below p_{r,0} take a condition whose family contains one more set C, nowhere dense in its own tree and containing the whole clopen piece of p_{r,1}. Such a condition exists: F_s need only be thin for T_s. Then C contains a clopen part of q, and q with the union of the families is not a condition.
**Repair.** Let T_q be the tree of the closed set of all z_s and all branch limits, and
F_q = { C cap [T_s] : s a node, C in F_s }.
The library's `cuts` and `rows_cuts` in `PartitionPromise/Families.lean` (read) are this operation, and its own fusion theorem cuts in the same way.
*Data.* z_s is a point of [T_s] in N; the pieces are the parts of T_s which branch off z_s, so they are clopen, pairwise disjoint, omit z_s and converge to z_s. The conditions at the children of s have their trees inside different pieces.
1. *T_q is perfect.* The set is closed, since the pieces at s converge to z_s and stems grow along branches. Infinitely many children were kept at each s, so z_s is not isolated, and a branch limit is a limit of points z_s.
2. *F_q is point-countable.* It is a union of countably many families, each point-countable, cut to trees.
3. *[T_q] cap [T_s]* consists of the points of T_q which come from nodes t extending s. For t incomparable with s the trees are in disjoint pieces. For t properly below s the point z_t is outside the piece which contains T_s.
4. *Each C cap [T_s], C in F_s, is nowhere dense in T_q.*
   *C not in N.* For each t the set {C' in F_s : z_t in C'} is in N and countable, so it is contained in N. So C contains no z_t. The z_t are dense in [T_q] and C is closed.
   *C in N.* The set of the conditions which are incompatible with p_s, or below p_s with a tree disjoint from [C], is dense: a condition below p_s has a tree in which C is nowhere dense, by the definition of the order. This set is in N. So each branch through s has a node t extending s with [T_t] disjoint from C. By 3, C cap [T_s] cap [T_q] is contained in {z_t : t extends s}. It is closed and countable, so it is nowhere dense in the perfect set [T_q].
5. *Below q.* Let T_q^s be the part of T_q from s on. Then (T_q^s,F_q) <= p_s: if S is a perfect subtree of T_q^s in which the members of F_q are nowhere dense, then for C in F_s the set C cap [S] = (C cap [T_s]) cap [S] is nowhere dense in S.
6. *The nodes are met.* Let r <= q. Its tree is perfect, so it has a branch which is no z_t. For each j this branch goes through a node s of level j, and a cone of r lies inside T_q^s. With 5 this cone is below p_s. So the p_s with |s| = j are predense below q, and 3.3 applies. QED
For *one* family F in N (partition posets) the set of conditions with a tree disjoint from C in F cap N is dense outright, and no cutting is needed. The text of [7] is then correct.
### 4.4 A remark of [7] which is false
"Finite splitting would not do here." The library fuses the same poset with *two* successors at each state (`State.lean`, `Fusion.lean`, read). The new point y_1 is chosen in no member of the family which contains the old point y (`Splits.avoid`). So every C, in N or not, misses one of the two. What finite splitting needs is the choice of the points outside countably many sets, not infinitely many children. Either fusion can carry the bounds; that of 4.2-4.3 is closer to the one for Miller forcing.

## 5. Section 3.2 of [7]: GAP; section 3.3: CORRECT
**3.2.** (i) For a Souslin tree T as an iterand, 2.2 asks for *every* b generic over N some node of level d over whose branch b is still generic. [7] shows this only for a b chosen with the tree in mind. So T is not shown to keep guesses in the sense of 2.2, and 2.4 does not apply to it as it stands. (ii) "If the tree comes last, use V[s] as ground model." Then P, an iteration of V, must be an iteration of V[s] of posets which keep guesses *there*. For Sacks and Miller forcing this is [2] 4.5. For the poset with promises it is not clear: V[s] has more families, so the poset of V[s][G_a] is not that of V[G_a].
*What I expect to work (not proved):* replace N by N[t] for all nodes t of level d at once. Choose b generic over each N'[t] and V covering all of them, and carry the countable family of models through 2.2-2.5. The proofs of section 4 use only that p_s, F_s, z_s are in N and that b meets dense sets of the larger model. Until this is written, 3.2 must not be cited. **3.4 does not use it:** the Souslin tree there is one of the ground model which survives, and it is never forced with.

**3.3.** Let W' have no new omega1-sequences of members of W. K is given by the run, a sequence of length omega1 of hereditarily countable objects, and its points are subsets of omega1. So K has the same points and the same clopen sets in W'. Since the algebra of clopen sets has size aleph1, the worry about ultrafilters in `property-B-6.md` 1.1 (read) does not arise. Subsets of K may be new. *Hereditarily separable:* a left-separated sequence of length omega1 with clopen neighbourhoods would be in W. *Completely normal:* for separated P, Q take countable dense H, L; the sets cl H \ cl L and cl L \ cl H are in W, separated, and contain P and Q. *Convergent sequences* are in W. QED

## 6. Section 3.4 of [7]: the exact row
**Test.** Does some recorded rule or theorem give A or B in cell 12 T? No: the rules for B need t > aleph1, or SR and SZ, or Souslin-free hypotheses, and SZ, K fail here. With `tools/universe_rows.py`, level paper, both variants are consistent with all rules. Undetermined are then Hp, F, Tr for the power row, and also N, V for the plain one.

*Ground model.* L[Add(omega1,aleph3)] satisfies diamond, CH and 2^aleph1 = aleph3 (memory; standard). In the library `exists_isGround true` (read) gives a model with `DiamondIn` and 2^aleph1 > aleph2.
**Reference to change.** `realised_noPartition_power` starts from `exists_ctm_ch_large_power`, which *does not state diamond*. The right theorem is **`exists_noPartition_tree`** (`JointProfiles/NoPartition.lean`, read). It has M with `IsGround M true`, the iteration `promiseSpec` of length omega2 over M, and a last step N. For `power = true` it gives `withTree true true false false false false false false`, and for `power = false` the same with 2^aleph1 = c.

*The thirteen values, from that profile.*
| property | value | why |
|---|---|---|
| BN (CH) | no | c = aleph2 |
| X (2^aleph1 > c) | power: yes; plain: no | ground model; collapse |
| D (s = aleph1), Hu, Me, R, M | D yes, the others no | s = b = d = cov(M) = non(M) = aleph1 (`Slalom` over a model of CH) |
| C (t > aleph1), Co (MA(aleph1)) | no | t <= s |
| E (no uncountable Q-set) | yes | 2^aleph1 > c; kept by the collapse |
| Z (Borel's conjecture) | no | b = aleph1 (`not_borelIn_of_boundingNumberEqAleph1In`) |
| O (Souslin's hypothesis) | no | a tree of the ground model survives (`souslin_iteration`) |
| Pa (partition into aleph1 closed sets) | no | `not_closedPartitionIn_of_avoiding` |

These are the values in `values-B.yaml`. The combination is cell 12 in columns power T and plain T of `notes/forcing/universe-combinations.md` (table read).
*Not A, not B in the power row:* 4.3, 3.5, 3.6. *In the plain row:* 3.3, since the last step for `power = false` is the collapse of `PowerCollapse`, whose property is `NoNewAleph1Sequences` (read).
*Caution.* The theorem `realised_noPartition` (plain row) comes from a **different** model, partition posets of one family followed by a Souslin tree. The value is shown for the row, by `exists_noPartition_tree false`, and not for that model. The variants are entered separately, so the file is right on this point.

## 7. Smaller points
* 4.1 is CORRECT: if R (alternating with the promises, over diamond) kept guesses, 2.5 would give diamond(non(M)) and a Souslin tree, but `realised_noSouslin_noPartition` has none.
* Section 0, item 2 of [7]: with the present files I count 38 rows with s = aleph1 and no value of B when the two new variants are left out; 26 have R or M. The remaining 12 are the eleven listed and the one with CH and SH, which [7] mentions. The files have changed since [7] was written, so I do not call the numbers 39 and 28 wrong.

## 8. Lean: what changes if the criterion replaces symmetry and definability
The present proof for Miller models finds, for each history, a correct guess in the ground model (`CorrectGuess`), and reads its index from the generic at a late coordinate. For this it moves the generic by involutions, and needs first-order definitions of all relations. With the criterion the guess is made in the ground model by diamond, and none of this is needed.

**No longer needed** (in `Forcing/FanGuessing/`): `Labels`, `Late`, `LateStages`, `Moving`, `Iteration`, `CorrectGuess` (its lemmas `exists_values` and `exists_parts` are replaced by 3.6), `GuessTable`. They stay for `fanGuessingIn_miller`, which proves more: full FG.

**Reused as they are.**
* `Theorems/FanGuessing/`: `Levels`, `Colouring`, `Stages`, `Steps`. `Continues`, `IsStep` and `exists_isStep` accept any sequence of finite sets, so a generic e_d is allowed. `Principle` and `Splitting` (from K to the space, and s = aleph1).
* `Theorems/FanGuessing/Capture`: the compactness part `exists_fan` and the argument of `captures_of_event`. Both are private, and the second is stated for `runOf T`; it should be stated for any run all of whose stages satisfy `IsStep`.
* `Forcing/FanGuessing/SlowWidth`: `exists_slow_width` for the existence of V.
* `Forcing/PartitionPromise/`: `Poset`, `Families` (`rows_cuts`), `Ray` (`exists_glued`, private at present), `Iterand`, `NewPoint`; `Decisive` for properness; `JointProfiles/NoPartition` for the row; `PowerCollapse` for the plain row.
* `SouslinFree/Countable/Requirements` (read: docstring): it treats countably many sets dense in the part of the poset inside N which need not belong to N. The sets {a : a forces some u in b into E_n} are of this kind. **So clause (b) of the criterion follows from `FinitelyDecisive` without a new fusion.** Clauses (c), (d) do not: the bound m belongs to a state and not to a condition, and a `Pool` must be closed under cones, which "has an interpretation below V from m on" is not.
* Pattern for 3.4-3.5: `SouslinFree/Countable/{Step,Track,LimitFusion,Limit,Successor,SuccessorLift,Iteration}` and `ProperPreservation/{FixedName,FixedLimit,FixedSuccessor}` (docstrings read). They carry a fixed object through master conditions at successors and limits. The object here is a triple (b, V, list of names with bounds). I did not check how much of their text can be shared.

**`Run.lean` must change:** `nextLevel` picks the finite sets by choice from the earlier stages. Here they are part of the response. One needs a second recursion whose input at d is (L,F,Z) with `Continues R d L`.

**New files, in this order.**
1. The poset E in the library's terms: conditions (x,L,s,i), with `Coheres`, `card_le`, `slack`, `Thin`, `Keeps` in place of (J). The finite step is the computation of `continues_limit`. The library's `Thin` and `Keeps` ask for each exponent m that something holds for almost all k; the number i of a condition plays the role of m.
2. Slow widths: call w slow if all powers of w are narrow for the sizes of all announced fans. The functions with 2^(2^w) <= k alone are not closed under products.
3. States and the lemmas (D), (I), (T), (P) of 3.2. **(T) is finite combinatorics and can be done first**, without forcing, like 1.1.
4. The iteration theorem (3.4, 3.5).
5. One fan-state fusion for Miller forcing and the promises (4.2, 4.3).
6. The run from diamond (3.6), and an internal form of the capturing principle with its bridge, on the pattern of `Internal` and `Bridge`. State it for *runs* and not for closed sets K: a run is an omega1-sequence of hereditarily countable objects, so it transfers to the collapse by `NoNewAleph1Sequences.func_mem`.

For Miller models the gain is only uniformity, as FG is known there. The gain is in iterands without symmetry or without a definition over the reals, such as the promises.

## 9. Changes made
`values-B.yaml`: `checked: true` with this report in `source` for `FG => ~R`, `FG => ~M`, `promises-12-power-T`, `promises-12-plain-T`. No other file was edited.
*For the author of [7]:* replace 2.2 by 3.1 here; add 3.4 to the proof of 2.4; cut the families in 3.1; delete the note on finite splitting; mark 3.2 as a gap; cite `exists_noPartition_tree` in 3.4.
This report contains repairs of my own (3.1, 3.4, 4.1, 4.3), which have had no second reader.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
