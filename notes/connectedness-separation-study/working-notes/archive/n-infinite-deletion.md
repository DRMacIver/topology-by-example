# Infinite deletion from a closed discrete set

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

This note records a bounded direct attack on the following question: if X is connected Polish, every finite deletion is connected, and D is infinite closed discrete, must X minus A be connected for some infinite A subset D? The general question remains unresolved here. No literature search or Lean claim is made.

## 1. Compact connected witnesses give an infinite removable set

There is a direct positive result under an explicit witness hypothesis. Let X be a separable metric space, D an infinite closed discrete subset, and x_* a point outside D. Assume that, for every finite F subset D, the union of all compact connected subsets of X minus F containing x_* is dense in X. Then some infinite A subset D has connected complement.

Choose a countable base (U_n) of nonempty open sets of X. Construct distinct a_n in D and compact connected sets C_n, each containing x_*, such that C_n meets U_n and all C_n avoid every chosen a_m.

At stage n the previously chosen compact sets form a finite union. Its intersection with D is finite: a closed discrete subset of a compact metric space is finite. Choose a_n outside that finite intersection and outside the earlier chosen points. The witness hypothesis, applied to F_n={a_0,...,a_n}, gives a compact connected C_n in X minus F_n containing x_* and meeting U_n. Future choices avoid C_n by construction, while C_n already avoids the earlier choices.

Put A={a_n:n in N} and C=union_n C_n. The sets C_n share x_*, so C is connected. It meets every basic open set, hence is dense in X. It is disjoint from A, so C subset X minus A subset closure(C). Every space lying between a connected set and its closure is connected. Thus X minus A is connected, as required.

In particular the conclusion holds if every finite puncture is continuumwise connected, meaning any two of its points lie in a compact connected subset of that puncture. It also holds if every finite puncture is path connected. The argument does not need completeness under those additional hypotheses.

The important limitation is the finite intersection with D of each witness. The Polish strip and port constructions can have no useful compact connected witnesses at all: a connected subset crossing their totally disconnected bulk can be forced to meet infinitely many core ports. Thus this argument does not address precisely the incomplete local-connectedness behavior relevant to the main conjecture.

## 2. What completeness would have to supply

A finite-deletion recursion by itself is insufficient. If X minus F_n is connected for every growing finite F_n, the decreasing intersection X minus union_n F_n need not inherit connectedness. To make the construction in section 1 work one needs connected witnesses which can be protected while still leaving infinitely many future deletion choices. Replacing a compact witness by an arbitrary separable connected witness loses that property: its intersection with D may be all of D minus F_n.

Likewise the existing bounded Lipschitz separator codes do not currently supply a compactness argument. Their zero sets may acquire points outside D under limits, even with uniform endpoint sign margins; that failure was already exhibited by actual Polish strip quotients. Closed discreteness of D ensures that subsets of D are closed, but does not make the zero-set multifunction lower semicontinuous.

One exact combinatorial formulation is useful. Let S be the family of subsets B of D for which X minus B is disconnected. The desired conclusion says that S omits some infinite subset of D; a negative example would have every infinite A contain some member of S. These two formulations are equivalent because X minus D is dense in X: adding points to a connected complement preserves connectedness, so disconnecting subsets are upward closed within D. The latter density holds because a connected nontrivial metric space has no isolated points and a closed discrete D has empty interior.

No analytic or coanalytic coding of this separator family has been established in general. A separation can be described by two open sets, but the requirement that they cover X minus B includes a universal quantifier over the Polish space. Projecting the corresponding code condition does not automatically give an analytic family. Similarly, passing from continuous binary functions on X minus D to their nonextension sets on D is not a linear binary edge derivative without additional hypotheses on the local germs. The existing Ramsey theorem for definable Fin-free cut subgroups therefore cannot simply be applied to this general deletion problem.

This notebook was written by Codex (OpenAI's AI model), working under the direction of David R. MacIver, who reviews it and is responsible for it.
