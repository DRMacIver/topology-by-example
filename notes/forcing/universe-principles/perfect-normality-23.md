# Perfect normality 23: attempts to repair ~L with SH in cells 4, 9 Q and in 1, 5 (power, plain)
23 December 2026. After checks 25, 26, 27. PROVED HERE = mine, **no second reader**. 9, 12, 14, 16, 20, 22 = parts of this series.

## 0. Result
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
**Plain rows.** With 2^{aleph1}=c, SH and ~L hold by 16; to be excluded is an uncountable Q-set. The proof for cell 7 (14, 8.6) uses countable traces. For Hechler forcing the closed set "no condition with stem s forces a neighbourhood out of Ċ" has to be replaced by the set of points of infinite rank, which is not closed; so the property must be kept for a larger class of sets (at least analytic), and I have no step for Sp(E) with that class. **This is a second way to 1 plain and 5 plain, independent of ℍ, and looks easier to me than the power rows.**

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

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
