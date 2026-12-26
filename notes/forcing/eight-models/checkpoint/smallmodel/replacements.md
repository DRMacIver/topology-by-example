# Uniform replacement under ccc and at guided limits

Fix an old transitive model V, old sets X and T, and a relation
R(D,A,t,u) first-order over V and evaluated externally on old arguments.
Assume extending D and shrinking A preserve R. For B ⊆ T write
Replaces(V,X,R,B) if some countable D ⊆ X in V works for all t ∈ B
and all countable A ⊆ X in V, i.e. ∃u ∈ B, R(D,A,t,u).

This captures two section assertions. For ordinary sections take
R as "u has the prefix of t and its last entry is in D or occurs
earlier in t". For fresh sections use "if the last entry of t is
outside D and new over its prefix, u has that prefix and last entry
outside A". The latter always admits u=t when the hypothesis fails.
All applications involve a fixed n and T=X^(n+1). These tuple domains
are absolute. The only new parameters of the replacement rule in an
extension are countable subsets of X.

Let P be ccc, E an open code on P × T. Then Replaces holds for
eval(E,G) in every P-extension if and only if some old countable
D ⊆ X works for the following old condition. Every p ∈ P forcing
E(t) and old countable A ⊆ X have an extension r ≤ p and a tuple u
such that r forces E(u) and R(D,A,t,u).

For the forward implication, fix G and cover its D by an old countable
D'. Every p ∈ G answers every such challenge with D', since a witness
u is an old tuple and some r ≤ p in G witnesses E(u). This is a
definable assertion on p with old parameters. By genericity it holds
below one p_G ∈ G. Existence of a D' that works below p is definable
and downward closed, so the ccc gives a countable antichain of such
p meeting all generics. Internal choice and countable union give one
old D covering all the corresponding D'. For arbitrary p, take a
generic containing p and refine it to meet one antichain member.
The answer there still works for the original p and D.

For the reverse implication use D itself. A new challenge A is covered
by an old countable A'. Whenever t ∈ eval(E,G), some p ∈ G forces E(t).
The set of responses to A' is definable and dense below p, so some r in
G forces E(u) for a response u to A'. Now u ∈ eval(E,G) and it also
answers A. This proves the equivalence. It uses ccc twice, to cover new
countable sets and to combine antichain witnesses.

At a nonzero limit K choose any proper prefix I and generic suffix.
Read the projected Borel test with one old prefix code F below a suffix
condition v. Every p agreeing with v and forcing E(t) has exact prefix
p|I forcing F(t). By induction every prefix extension satisfies
replacement, so the equivalence supplies one old D for F. Apply its
criterion at p|I for any old challenge A, giving r ≤ p|I forcing F(u)
and R(D,A,t,u). A generic pattern extending both v and the tail guide
of p witnesses supported truth of the projected event at r. Pure
realization gives q with prefix r, matching this pattern, and forcing
E(u). The guides of q and p agree on the entire interval above the
prefix, and r is a common stronger prefix. The meet-over-prefix lemma
therefore gives s ≤ p forcing E(u). Hence v supports responses for
every p agreeing with v. This last assertion, including existence of
one such old D, is first order and independent of I. Coverage gives a
countable list of patterns covering all p, and internal choice with
countable union gives one common D. Apply the reverse implication.

For a fan, each stem corresponds to one Borel test on the old tuples,
the set of possible witnesses at that stem. Any p of that stem forcing
E(t) has t in the test. The ground property supplies a response u in
the same test, witnessed by a condition with the same stem. The two
conditions are compatible, so one stronger condition forces E(u).
Countably many stems suffice for a common old D. A tree step with
fixed countable subsets has the same Borel tests and countable
challenges. A specialized C step still needs a separate argument.

The equivalence requires definability only in the ground, since the
rules are interpreted as predicates with fixed meaning. No support
witness must be a uniform code readable through all suffix generics.
The uniform D is for one test at one cut, chosen internally from the
ground. Notice that compatibility of guides would not suffice for
arbitrary overlapping prefixes. The exact prefix in realization is
essential for meeting above r.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
