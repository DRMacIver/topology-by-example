# Independent audit of the robust-core Bernstein extensions

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

The Bernstein-extension argument in the section "Relocating a countable core into the closed perfect core" of `p3.md` passes. This audit concerns the stated robust branch, not the existence or exclusion of that branch.

Let Y be a nontrivial Polish biconnected space, let Q=P intersect Y be closed and totally disconnected, and assume Y minus A is connected and has no dispersion point for every countable A subset Q. Also assume Y minus Q is totally disconnected. Partition Q into Q_0,Q_1, each meeting every nonempty perfect subset of Q, and put Y_i=(Y minus Q) union Q_i.

## Density, including isolated points of Q

No relative nowhere-density or perfection assumption on Q is needed. A nonempty open subset O of Y either meets Y minus Q or is contained in Q. In the latter case O is a crowded Polish space: an isolated point of O would be isolated in the nontrivial connected T1 space Y. It contains a compact perfect subset, which meets Q_i. Thus Y_i is dense in Y.

The same argument applies after a single deletion. The ambient Y minus {q} is Polish and is connected and nondegenerate by the no-dispersion-point finite-removal theorem. It is therefore crowded. Consequently Y_i minus {q} is dense in Y minus {q}, whether q belongs to Q_i or to Y minus Q.

Possible isolated points of Q can be assigned to either part. They do not affect the argument: no singleton open in Y can occur, and any ambient open set wholly inside Q has the crowdedness just checked.

## Interfaces and connectedness

Suppose Y_i has a separation into nonempty relatively clopen sets A,B. The ambient closures cover Y by density, and S=closure_Y(A) intersect closure_Y(B) is disjoint from Y_i. Hence S is a closed subset of Y contained in Q minus Q_i. If S were uncountable, the perfect-set theorem for the closed Polish set S would supply a nonempty compact perfect subset of S, contradicting the defining property of Q_i. Thus S is countable.

The two nonempty open sets Y minus closure_Y(B) and Y minus closure_Y(A) partition Y minus S. This contradicts the assumed connectedness of Y minus every countable subset of Q.

For a separation of Y_i minus {q}, perform the same closure construction in Y minus {q}. Its interface S is closed in that punctured Polish space, not necessarily in Y. An uncountable such S contains a compact perfect subset K. The inclusion into the Hausdorff space Y keeps K compact and closed, with the same subspace topology, so K is still a perfect subset of Q. Again S must be countable.

Robustness applies to S despite its possible failure to be closed in Y. It makes Y minus S connected and without a dispersion point; finite-removal then makes Y minus (S union {q}) connected. This contradicts the punctured separation. Density in the nontrivial punctured ambient space also guarantees that every Y_i puncture is nondegenerate. Hence each Y_i is connected and has no dispersion point.

## Non-Polishness and scope

There is one useful explicit justification for the final prose claim. The closed Polish set Q must be uncountable. If it were countable, robustness would make the totally disconnected space Y minus Q connected and nondegenerate. Thus Q has a nonempty perfect kernel. Both Q_i meet every perfect subset of that kernel, and neither contains a perfect subset. Each Q_i is consequently uncountable and non-Borel in Q. If Y_i were Polish in its subspace topology, it would be G_delta in Y, making Q_i=Y_i intersect Q Borel in Q, a contradiction.

The two non-Polish connected extensions share all of the open totally disconnected set Y minus Q. The proof does not split this overlap, produce disjoint connected subsets, or refute biconnectedness. No hidden Borel or Polish claim about Y_i is used in the connectedness proof.

This notebook was written by Codex (OpenAI's AI model), working under the direction of David R. MacIver, who reviews it and is responsible for it.
