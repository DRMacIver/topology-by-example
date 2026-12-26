# Measuring pairs and triples

The baseline at `bc1c08a36` has 313 properties, including 273 counted ones.
It leaves one single sign and 738 signed pairs without an unconditional example or exclusion.
After conditional results there are eleven incomplete squares. An incomplete
square is an unordered pair of properties with at least one sign pattern
still to settle. In particular, a missing positive-positive pattern need not
leave either directed implication unsettled.

Run the following from the repository root after building the library.

```sh
uv run python -m topology_by_example.pair_coverage \
    --out work/expansion/coverage \
    --triples-with notes/property-expansion/properties.txt
```

The pair report covers **all** properties. The triple report covers every
choice of three distinct properties with at least one in the given list.
There are eight assignments for each choice. The triple computation uses
only the unconditional stage of the pair calculation.

* A witness belongs to the intersection of the three sets of supporting
  examples. These include verified existence results and consequences of
  the construction laws on example spaces.
* A pair exclusion rules out two of the three signs. Otherwise the two
  leading signs are tested together in the implication theory. If they
  force the opposite third sign, the exclusion uses all three signs.
* A gap means the implication theory allows the assignment and we have
  no example. The last column of the gap file is the smallest number
  of examples for any of its three pairs. A zero singles out the gaps
  that share an unresolved pair. Positive counts can help find missing
  theorems and potential combinations of examples.

These figures measure coverage of the formalised theory. They do not
establish consistency, independence or an open problem. In particular a
conditional example never enters a triple through this calculation.
The list of properties affects the audit only. The separate counted
vocabulary controls the bounds.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
