# Perfect normality 23: attempts to repair ~L with SH in cells 4, 9 Q and in 1, 5 (power, plain)
23 December 2026. After checks 25, 26, 27. PROVED HERE = mine, **no second reader**. 9, 12, 14, 16, 20, 22 = parts of this series.

## 0. Result
**Added in the second round (section 6): 5 plain S has a universe in which L fails (6.6, PROVED HERE, no second reader).** 1 plain S stays open, with one step proved and a plan. The rest of this section is the state after the first round.
**No row is settled. The inaccessible cardinal does not repair 22, 5.8.** ~L with SH is open in 4 (plain, power, Q), 9 Q, 1 and 5 (power, plain). The repairs of checks 25 and 26 are worked into parts 20 and 22, marked [R]; the wrong statements are marked there. New: 1.1 (one-step lemma), 1.3, 1.4 (two exclusions), and exact failure points.
The time asked for (30 minutes on each side) was **not** reached; see section 5.

## 1. Cells 4 and 9 Q: realise
**1.1 Lemma (PROVED HERE).** *Let K⊆2^{w1} be compact and HL in V. (a) K is HL after every σ-closed poset. (b) K is HL after every poset P which is a complete part of (σ-closed)\*(σ-centred).* No hypothesis (M), (O^m) or (Ψ) is used.
Proof. K is HL iff each sequence (σ_i), i<w1, of basic boxes has an α and a finite F⊆α with K∩[σ_α]⊆∪_{β∈F}[σ_β] (compactness). In an extension this inclusion for old boxes is absolute, if K is read as the closed set with the same finite traces. (a) Let h_0 force that a sequence is bad. Decide its members one by one along a descending sequence h_i, i<w1. The sequence obtained is in V, so some α, F are as above, and h_α forces the same: contradiction. (b) By (a) we may suppose that P is σ-centred, up to a larger extension, where a bad sequence stays bad. Let p_i decide the i-th box. Uncountably many p_i are in one centred part; take α, F for these; a common lower bound of p_α and p_β, β∈F, gives a contradiction. QED
So Miller, Mathias, Laver forcing and the posets with big families keep K HL *at every stage at which it is HL*, although (Ψ) is lost (20, 3.1). For good families one needs their pure parts (check 25). **For 9 Q this leaves two statements:**
* **(Lim)** *K stays HL at limits of cofinality w of the countable-support iteration;*
* **(Sp)** *after unbounded reals, Q'_S and Q_Y keep K HL.* (Their proofs in 22 give (O^<w) only, and (O^<w) gives HL only together with (M) or (Ψ).)

**1.2 Failure of (Lim).** At step n we have p_n and the set I_n of boxes which some p<=p_n forces into İ. For each trace A of a box [σ_α], α>=δ, the box is covered by finitely many members of I_n∩N; let k_n(A) bound their numbers in a fixed list. A fusion which treats at step n the boxes of number <=f(n) settles A if k_n(A)<=f(n) for one n. *For a countable set of A this is easy; there are aleph1 many traces A, one for each N_e, and f must serve all of them.* In V this is (Ψ); after a Miller real it is false for functions k(A) coming from the stages. **One line: HL at a limit asks one condition to beat aleph1 many functions, and single steps give no bound for them.**
Treating one e at a time (one q_e for each e>=δ) does not help: a condition which forces α∈İ need not be compatible with q_e for its own e.

**1.3 Another space: finitely many traces.** *If all N_e are countable, K gives a Souslin tree (PROVED HERE).* N_e has an isolated point q; the set C of points of K above q⌢1 is clopen. Incomparable nodes q⌢1 give disjoint C. K is ccc, so there is no uncountable antichain among these nodes; an uncountable chain would give a strictly decreasing w1-sequence of clopen sets in K, which is not HL. So the N_e must be perfect, and get new points with each new real.
**1.4 Another space: points replaced by maps.** Let T_d be a countable set of continuous maps F:2^d→K_d, N_e the image of one of them, and "o→o'" agreement of clopen sets on a finite set of coordinates. Then each box has *countably many traces*, one old box covers a new one, and (Lim) is 9, 2.3 word for word. *Why it fails:* for the lemma on branches (9, 4.1) one needs, besides F, a second map F' with the same restriction to e, the same values on a finite set, and different below e+w. If F'=F∘h, the pair (F,F∘h) is not generic, and (O^2) is false for it. If F' is independent of F, its image must lie in later sets N_i, which are images of single maps generic over F'. Without F' the order of the F_e, up to h, is a Souslin tree. *Control:* with (O^m) for all tuples the poset of 14, 8.7 would be ccc, would keep the invariant, and would contradict the theorem which one gets.
**1.5 Diamond guess of the iteration's names.** σ-closed and property K stages can be guessed. A name of a bad family at stage w2 has a countable trace in N, and N_e, e>=δ, can be chosen generic over a model with this trace. But the N[G]-generic condition is needed for all e>=δ at the same time: 1.2 again. **1.6 Order of forcing changed:** d>aleph1 first and then bounding posets: countable supports over a model of ~CH collapse c to aleph1; random reals destroy Q-sets (18, 5.2). So this fails for 9 Q and gives s=aleph1, not cell 4.
An inaccessible does not help here: the chain condition is not the difficulty.

## 2. Cells 4 and 9 Q: refute
*Question:* do the values of these rows with SH imply L? With SH, ~L is consistent with b=cov(M)=s=aleph1<d (9 power), with a Q-set and cov(M)=aleph1 (11, Q), with s>aleph1=b (3, 7: check 24, 18). So the implication would have to use together "d>aleph1, cov(M)=aleph1 and a Q-set" (9 Q), or "s>aleph1 and cov(M)=aleph1" (4). **Failure, one line:** *cov(M)=aleph1 gives aleph1 meagre sets covering the line, which is an object and not a uniformisation; I found no way to use it to make K separable.* This was a short look only, without a time of its own.

## 3. Cells 1 and 5: the preparation ℍ
Wanted: for aleph2 many P in turn, a forest as in 22, 5.1; aleph2 kept; 2^{aleph1}>c=aleph2.
**3.1 Inaccessible κ, iterands of size <κ.** Correct chain condition, κ=aleph2 in U, CH. *But 2^{aleph1}=κ=aleph2=c at the end* (as check 27 says). For 2^{aleph1}=c no forest is needed at all: 16, section 4, lists the trees. So nothing is gained: not a power row, and "no Q-set" is not proved.
**3.2 Inaccessible κ, and λ>κ subsets of w1 added first.** Then the forests must have branches for λ trees, so the iterands have size λ. By a Delta-system for the hereditary supports (each of size <κ) one gets p and πp, π exchanging coordinates in λ. They have the same (T,A) below δ and S, πS on the same branch. Level δ of S and of πS are independent names: *the same obstacle as for the p.i.c.* To avoid it, p should decide S(δ) at each coordinate of its support. If S^{n+1} depends on the forest at β_n, for β_0<β_1<..., the heights would have to decrease: impossible (check 27, (ii)). If they are raised step by step instead, all of them end in a new undecided limit.
**3.3 λ subsets added last.** The forests are then in the model before, and by 22, 5.2(ii) get no new uncountable branches from a proper extension. So they do not contain the new trees.
**3.4 One product over V.** The names S for stage β are names for ℍ_β, not elements of V, since P_β is built from earlier forests. So one product does not suffice; one has the dependence of 3.2.
**3.5 Several nodes above a limit branch.** 𝒬 is not ccc if along one branch S such bad splittings occur at a stationary set of levels (check 27, (iii)). The p.i.c. makes them occur at the levels N∩w1. *Tried:* bad splittings only at levels in a stationary set E, to be made nonstationary at the end. But the antichain in 𝒬 exists already in U, and after a club is shot there are new trees which no forest contains.
**3.6 No forest: wide trees.** Let ℂ be the tree 2^{<w1} (Cohen subsets of w1), and σ a ℂ\*P-name of a Souslin tree. Let S̃ be the tree of pairs (q,w), w a point of σ of level at most |q|, with values decided by q. It has size aleph1 (CH). If it has no uncountable chain, the poset Sp(S̃) of finite partial specialising functions is ccc, and it specialises σ(g) *for every later g at once*. Then P could be built in a model with 2^{aleph1}=aleph2 by ordinary bookkeeping, and λ Cohen subsets of w1 be added at the end. **This would give 2^{aleph1}>c without any forest.**
*Failure, one line: S̃ has uncountable chains in U.* ℂ is σ-closed, so one can build g∈U step by step together with a branch of σ(g), if σ is, for example, the generic tree of countable conditions. Restricting q to a dense set does not help (each dense set in a σ-closed tree contains uncountable chains). Replacing ℂ by the poset of closed bounded subsets of a stationary co-stationary E_0 removes the chains in all proper extensions of U, but not in U[g], where the same construction can be made along the club g; there Sp(S̃) is no longer ccc.
*What remains usable:* names σ for which S̃ has no uncountable chain in U[g] are treated by one poset of size aleph1. The bad names are those which look like case (A). So case (A) is again the whole difficulty.
**3.7 c singular of cofinality w1** (then 2^{aleph1}>c for free): there are c^+ trees in each stage and no family of c sets of size aleph1 which contains an uncountable part of each uncountable subset of c. Trees with support cofinal in c are not listed.
**Point of failure for 1 and 5 power (one line):** *two case (A) trees which agree below δ and not at δ cannot run along one branch up to δ, and every proof of the aleph2-chain condition at limits of cofinality w known to me puts them there.*
**Plain rows.** With 2^{aleph1}=c, SH and ~L hold by 16; to be excluded is an uncountable Q-set. The proof for cell 7 (14, 8.6) uses countable traces. For Hechler forcing the closed set "no condition with stem s forces a neighbourhood out of Ċ" has to be replaced by the set of points of infinite rank, which is not closed; so the property must be kept for a larger class of sets (at least analytic), and I have no step for Sp(E) with that class. [Added: done for cell 5 in section 6.] **This is a second way to 1 plain and 5 plain, independent of ℍ, and looks easier to me than the power rows.**

## 4. Cells 1 and 5: refute
No new idea beyond 22, section 3; no time was spent on it in this round.

## 5. Times (`date`, UTC, 23 December 2026)
| approach | start | end | result |
|---|---|---|---|
| 1. cells 4, 9 Q, realise (reading checks 25, 26 included) | 04:59:14 | 05:07:06 | not settled |
| 2. cells 1, 5, realise: inaccessible, product, wide trees (reading check 27 included) | 05:07:06 | 05:13:58 | not settled |
| repairs in parts 20 and 22 | 05:13:58 | 05:14:10 | |
| 3. cells 4, 9 Q, refute | not timed | | short look inside the time of row 2; counts as 0 recorded minutes |
| writing this file | 05:15:06 | 05:15:15 | |

I did not run `date` between the ideas inside approaches 1 and 2. None of the eight open rows has 30 recorded minutes on a side, so none may be listed as an open question yet.

## 6. Cells 1 and 5, plain rows: no uncountable Q-set
**Result.** *5 plain S has a universe in which L fails (6.6, PROVED HERE, no second reader; rests on part 16, sections 1-3 and 5).* 1 plain S is not settled; one step is proved (6.7), limits are not (6.8); a plan with one unproved lemma is in 6.8, (e).

**6.1 Definitions.** The iterands are: Hechler forcing 𝔻 (conditions (s,f), s∈w^{<w}, f:w^{<w}→w; t extends (s,f) if t(i)>=f(t|i) for |s|<=i<|t|), Cohen forcing, and Kill(S) of 16, 3.4. All names are names of Borel codes.
**(G)** for a ccc poset P over a model W: *for every P-name Ḃ of a Borel set and p∈P, the set {x∈2^w∩W : p⊩x∈Ḃ} is Borel in W.*
Then {x : some q<=p forces x∈Ḃ} is Borel too (complement of {x : p⊩x∉Ḃ}). By ccc the rank of a name is bounded in W, so inductions on the rank are possible.
(G) fails for Mathias-Prikry forcing M(U): with m the generic set, {x : ⊩ m⊆\*x} is U.

**6.2 𝔻 has (G).** Write s⊩\*φ if (s,f)⊩φ for some f. For Q⊆w^{<w} let Q^ be the least set which contains Q and each s with s⌢j∈Q^ for infinitely many j. If s∉Q^, then almost all s⌢j∉Q^, so some f has no t∈Q extending (s,f). If s∈Q^, there is no such f, by induction on the rank. So "s∈Q^" is Δ^1_1 in Q, and {x : s∈(Q_x)^} is Borel if x↦Q_x is.
Claim: for all s, {x : s⊩\*x∈Ḃ} and {x : s⊩\*x∉Ḃ} are Borel. *Basic clopen sets:* let σ̇ be a name of a finite string. s⊩\*(σ̇⊂x) iff s∉(N_x)^, N_x={t : t⊩\*σ̇=σ for some σ⊄x}; similarly for the negation. *Intersections φ=∀k φ_k:* s⊩\*φ iff s∉N^, N={t : ∃k t⊩\*¬φ_k}; and s⊩\*¬φ iff s∉N'^, N'={t : t⊩\*φ}. Complements are included. Finally (s,f)⊩φ iff no t extending (s,f) has t⊩\*¬φ. QED Countable posets have (G) by the same induction, without ranks.

**6.3 Kill(S) has (G).** *Case A, the iterand S:* S adds no reals; some level δ decides the code, so {x : s⊩x∈Ḃ} is a countable intersection of Borel sets.
*Case B, the iterand Sp(E):* **every real of the extension lies in a Cohen extension.** Let N be a countable elementary submodel with S,E,Ḃ∈N, δ=N∩w1; E∩N is the set of nodes of E below level δ. For y∈E\N let π_y be the set of its predecessors in E∩N. It depends on y|δ only, so there are countably many π_y. Uncountably many nodes of E are above y|δ: the minimal nodes of S with only countably many nodes of E above them form an antichain, so all nodes of E above one of these lie in N.
Let R be the set of pairs (q,Φ): q∈Sp(E)∩N, Φ a finite set of pairs (π,n), π one of the π_y, and q(w)≠n for w∈π. Larger pairs are stronger. R is countable. Put ρ(p)=(p|N, {(π_y,p(y)) : y∈dom p\N}). *ρ is a projection:* let (q,Φ)<=ρ(p). For each (π,n)∈Φ which is not in ρ(p) choose a new node z of E\N with π_z=π, different nodes for different pairs, and give it the value n. The result, with q∪p, is a condition: a node w∈N of value n below z is excluded by the promise; a node y∈E\N comparable with z has π_y=π, so if its value were n, (π,n) would be in ρ(p) or two pairs would be equal.
Maximal antichains of N are contained in N, and G∩N is given by ρ[G]. So Ḃ is an R-name, p⊩x∈Ḃ iff ρ(p)⊩_R x∈Ḃ, and 6.2 for countable posets applies. QED
Kill(S) is one of these below each member of a maximal antichain of the stage before; the choice is known at that stage.

**6.4 Iterations.** *If all iterands of a finite-support iteration have (G) in their models, then P_{α,β} has (G) over V_α for α<=β.* Induction on β.
*Successor:* (p,q̇)⊩x∈Ḃ iff p forces x into the Borel set {y : q̇⊩y∈Ḃ} of V[G].
*Cofinality > w:* Ḃ is a name of an earlier stage.
*Cofinality w,* β=sup β_l. Fix m and p=1 (a condition p lies in some P_{β_l}; use the successor argument). For V_m=V_{β_m} we show by induction on the rank that {x∈V_m : ⊩x∈Ḃ} and {x∈V_m : ⊩x∉Ḃ} are Borel in V_m, for all m. Names of finite strings: countable intersections, by an antichain which decides the string. Let φ=∃k φ_k.
 ⊩¬φ is ∩_k{⊩¬φ_k}. For ⊩φ let Y_l={x∈V_l : ⊩_{β_l,β} ¬φ(x)}, Borel in V_l by what was just said. x fails to have ⊩φ iff some q forces ¬φ(x); q lies in some P_{β_m,β_l}, and then q⊩x∈Y_l. So the complement of {⊩φ} is the union over l>=m of {x : some q∈P_{β_m,β_l} forces x∈Y_l}, and these are Borel by (G) for P_{β_m,β_l}. QED

**6.5 No uncountable Q-set.** *Let P have length w2 over GCH, all iterands of size at most aleph1 with (G). Then there is no uncountable Q-set at the end.* Let X be a set of aleph1 reals. X∈V_α for some α<w2, and CH holds in V_α. List the Borel sets B_i, i<w1, of V_α with B_i∩X uncountable; choose different a_i,b_i∈B_i∩X and let A={a_i : i<w1}. No Borel set B of V_α has B∩X uncountable and contained in A. Suppose A=X∩∪F_k at the end, F_k closed. Some F=F_k has F∩X uncountable. Let p force this and F∩X⊆A. B={x∈V_α : some q<=p forces x∈Ḟ} is Borel in V_α by 6.4, contains F∩X, and B∩X⊆A since A∈V_α. Contradiction. QED (The same proof excludes every Q_α-set.)

**6.6 Theorem (PROVED HERE).** *Con(ZFC) implies the consistency of 5 plain S with ~L.* In V' iterate w2 times with finite supports: 𝔻, Cohen forcing, and Kill(S) for all Souslin trees S by bookkeeping.
(PN): 𝔻 is sigma-centred; 16, 1.3, 1.4, 3.4. So K stays HL and L fails, and SH holds, as in 16, section 4. c=2^{aleph1}=aleph2. b and cov(M) (so d, non(M)) are aleph2. s=aleph1: the splitting sequence is kept by 𝔻 and by ccc posets with countable traces (`Forcing/HechlerSouslin/Preserve.lean`, header read, not its proof; Kill(S) has countable traces, 16, section 5). No uncountable Q-set: 6.5. QED
*Test:* the posets which make a Q-set are sigma-centred too; they fail (G), as they make an arbitrary A⊆X relatively F_σ. M(U) fails (G) as well, so nothing is claimed for it.

**6.7 Cell 1: one step (PROVED HERE).** By 6.6 only s>aleph1 is missing. (Finite-support iterations of definable ccc posets keep s=aleph1, a theorem of Judah and Shelah, quoted from memory; so a poset like M(U) is needed.)
**(H)** for (X,A): *no analytic set B has B∩X uncountable and contained in A.* **(C)**: the same for closed B.
**Lemma.** *Assume CH and (H) for aleph1 many pairs (X_i,A_i). There is an ultrafilter U such that M(U) forces (C) for all of them.*
Proof. Build U in w1 steps from countably generated filters 𝓕=⟨f_n⟩, deciding all subsets of w, and treat each pair (K,i), K⊆2^w×P(w) closed. Let B={x : ∃F∈K_x ∀n F∩f_n is infinite}, an analytic set. If B contains some x∈X_i\A_i, put such an F∈K_x into the filter. Otherwise B∩X_i⊆A_i is countable by (H), and only for these x can K_x meet U.
Suppose (t0,F0) forces Ċ∩X⊆A uncountable, Ċ closed. For one t and uncountably many x∈A some (t,F_x)<=(t0,F0) forces x∈Ċ. Let K be the closure of the set of these (x,F_x). It meets U above uncountably many x∈X, so there are z∈X\A and F∈K_z∩U. Then (t,F∩F0) forces z∈Ċ: if (t',F') below it forces [z|k]∩Ċ=∅, take (x,F_x) so near to (z,F) that x|k=z|k and t'\t⊆F_x; (t',F'∩F_x) forces x∈Ċ, a contradiction. But z∉A. QED
The number of pairs is no problem: at stage β treat the pairs chosen at stages α<β.

**6.8 Point of failure for 1 plain S (one line):** *(H) has to hold in every V_β, since a later dominating real makes the trace of an old analytic set F_σ; and I cannot show it at limits β of cofinality w (nor have I written the step from V_β to V_{β+1}).* (C) passes through all limits, (H) does not by the same proof; in 6.4 this was the work of (G).
Tried against it (a-d), and what is left (e):
* *(a) U_β containing the earlier generic sets m_γ.* If cf β=w1 and the m_γ are cofinal below β, M(U_β) has (G) for Borel functions of X, since {x : φ(x)∈U_β}={x : m_γ⊆\*φ(x)}. But the first M-stage after α, and each M-stage with a last M-stage before it, is not of this kind. *Failure:* a well-ordered set of stages has such members.
* *(b) All U_β generic at once,* by a sigma-closed preparation of names (countable supports) followed by the ccc iteration; then change one bit A(ξ) by an automorphism. *Failure:* the trees S depend on A(ξ) above some level δ; the two copies of Sp(E) have different reals, and a set generic for Mathias forcing over a model with one more Cohen real is not generic over the smaller model (the Cohen branch of 2^{<w} is almost disjoint from an old maximal almost disjoint family).
* *(c) A Souslin tree S\* as last step* (this gives E at once). SKETCH: V' can be prepared with a tree S\* that has at most one branch g in each extension with the same w1; V'[g] should still be nice, since S\* and its generic construction together have a dense sigma-closed part. An S\*-name T of a tree with case (B) over V'[g] can be treated. *Failure, case (A):* the poset adding "a name of a branch of T" is not ccc if uncountably many limit paths of T are extended for one continuation of g|δ and not for another.
* *(d) w1 many iterations of length w2, one after the other:* E holds (reals an increasing union, 11, 1.2(c)), but non(M)=aleph1.
* *(e) SKETCH, the best lead: A avoids definable sets, and Kill(S) is replaced by Cohen reals.* Take all U_β generic at once as in (b), and w1 Cohen reals after each stage. For x∈X the question "does some p<=p0 force x∈Ḟ?" is asked in V_α. If the set B of these x belongs to a class 𝒞 of at most aleph1 sets which is fixed before A is chosen, for example the sets definable over (HC,∈) of V_α from a real, choose A so that no uncountable B∩X, B∈𝒞, is contained in A; then 6.5 applies, and neither (H) at limits nor (G) is needed. Without the stages Kill(S) the iteration is uniformly definable over HC, so this looks right. With them one needs
 **Lemma (NOT PROVED).** *Let p0 and Ḟ lie in a countable elementary submodel N. For Borel statements about names in N, the iteration below p0 is equivalent to the one in which Sp(E_β) is replaced by the countable poset R_β of 6.3 for β∈N, and each other Kill(S_β) by nothing.*
 *Intended proof:* a back-and-forth system between conditions; the values of the specialising functions outside N correspond to unused Cohen reals of the block after stage β. (An embedding is not possible, by the failure in (b).)
 *Not checked:* the back-and-forth at Mathias-Prikry stages and with countable supports in the preparation; that the names of the path sets π_y, which depend on stages outside N, can be carried along; the aleph2-chain condition of the preparation.
 *Control:* for a poset that makes A⊆X relatively F_σ the lemma fails, as it must: its conditions contain reals x∈X with their labels, and so have uncountably many traces on N.

**6.9 Refute 1 plain S.** SH, c=2^{aleph1}, E and large b, cov(M) do not give L, by 6.6. So a proof of L would have to use s>aleph1 together with "no Q-set"; s>aleph1 alone does not suffice (1 Q S, part 16). **Failure, one line:** *the negation of L gives a space of weight aleph1, and I know no way from it to a set of reals all of whose subsets are F_σ.* Short look only.
*For 1 and 5 power, refuting side:* the model of 6.6 also satisfies WB (part 11, section 1) for sequences of Borel sets of bounded rank: apply (G) to {c : p⊩ḃ∈A_c}, and choose g on the codes as A was chosen in 6.5. So a proof of L in 5 power would have to use more of 2^{aleph1}>c than this. Nothing further was tried.

**6.10 Times** (`date`, UTC)
| approach | start | end | result |
|---|---|---|---|
| 1 and 5 plain, realise (library and notes read; 6.1-6.8 worked out; includes the first writing of 6.1-6.9) | 05:16:28 | 05:37:17 | 5 settled; 1 not |
| 6.9 and corrections | 05:37:17 | 05:38:09 | |

`date` was not run between (a)-(d). 1 plain S has less than 30 minutes for realising and no recorded minutes for refuting; the power rows 1 and 5 were not taken up again. So none of these three may be listed as open yet.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
