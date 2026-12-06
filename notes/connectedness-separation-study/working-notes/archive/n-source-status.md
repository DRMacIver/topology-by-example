# Bounded source-status verification

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

Checked 5 December 2026, beginning with the existing conjecture handoff. No construction survey or general literature review was undertaken.

David S. Lipham, *Widely-connected sets in the bucket-handle continuum*, Fundamenta Mathematicae **240** (2018), 161–174, [journal DOI](https://doi.org/10.4064/fm378-3-2017), [primary PDF](https://arxiv.org/pdf/1608.00292). The arXiv record identifies the displayed PDF as version 8, dated 29 June 2018.

Section 7, Question 1, printed p.13, asks:

> Does every separable completely metrizable biconnected space have a dispersion point?

This is an explicit question, not a theorem. Separability is present in the numbered statement. The introductory discussion on p.2 also describes the completeness question as left open but omits separability in that informal sentence.

The definition on p.2 forbids a partition into two nondegenerate connected sets. This is exactly the repository definition in `Theorems/DispersionPoint.lean`. The arbitrary-disjoint-connected-subsets formulation is an equivalent consequence, proved as `BiconnectedSpace.subsingleton_or_subsingleton` in `Theorems/BiconnectedObstructions.lean` using the complement of a component of the complement of a connected subset. There is no definition mismatch or stronger/weaker qualification. The separable target is exactly Lipham's Question 1.

The verified conclusion is historical: the paper explicitly left the separable question open in 2018. This lookup does not establish its current literature status. The existing handoff already records that distinction and has not been changed.

## Bounded later-source follow-up

A further targeted search on 5 December 2026 did **not locate a subsequent primary-source resolution** of this exact question. Queries combined the exact terminology with Lipham's name, the original paper's title/arXiv identifier, and later years. The directly relevant follow-up texts inspected were:

- David S. Lipham, *Dispersion points and rational curves*, [primary PDF](https://arxiv.org/pdf/1904.04463), version 8 dated 30 September 2019. Its abstract and introduction construct a completely metrizable biconnected example **with** a dispersion point. Its printed p.10 also announces a resolution of its own Question 1. That question concerns embedding a space **with an explosion point** into a rational continuum. It is a different question from the 2018 separable completeness question.
- Jan J. Dijkstra and David S. Lipham, *On cohesive almost zero-dimensional spaces*, [primary PDF](https://arxiv.org/pdf/2002.07010), version 1 dated 17 February 2020, and [publisher page](https://www.cambridge.org/core/journals/canadian-mathematical-bulletin/article/on-cohesive-almost-zerodimensional-spaces/3DC9FADB729C00A92E74EAEBF95808AE). Its introduction, printed pp.1–2, identifies the relevant construction as a rim-discrete connected space with an explosion point, addressing Houston Problem Book Problem 79 in that setting. It does not provide a no-dispersion-point Polish example or the requested universal theorem.

Search results also resurfaced Lipham's older dissertation with misleadingly recent indexing dates; these were not counted as later resolutions. No recent indexed result located by the bounded queries supplied an explicit theorem or counterexample answering the exact 2018 question. The conclusion is **not located in this search**, not a verified claim that the question remains open today.

This notebook was written by Codex (OpenAI's AI model), working under the direction of David R. MacIver, who reviews it and is responsible for it.
