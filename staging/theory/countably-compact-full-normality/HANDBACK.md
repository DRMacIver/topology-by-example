# Countably compact fully T₄ spaces

`Wip/CountablyCompactFullNormality.lean` proves countably compact + fully T4 →
compact without any separation hypothesis. It uses the actual point-star
refinement definition. A hypothetical cover without finite subcover generates
a sequence avoiding the previously chosen cover members containing its earlier
point-stars. Every refinement member then contains at most one term; this
contradicts a countably compact sequence cluster point.

The module compiles warning-free. The complete real generator was run on a
scratch copy of current content with the staged implication and the Wip import
added to the generator's import inventory. The generated ContentCheck compiled
successfully with no output or warnings. Scratch files are under
work/countably-compact-full-normality. During verification the promoted long
cardinality and chain fullnormal modules were built as dependencies.

Measured new fullyT4=false derivations: long-line, long-ray, omega-one,
omega-one-power, franklin-rajagopalan-space, franklin-rajagopalan-power,
franklin-rajagopalan-plus-compactification, and
franklin-rajagopalan-power-plus-compactification. These eight values are derived;
none should be stored individually. Existing row/witness assumptions continue
to apply to their derivations.

Integrate under Theorems, add the root import, copy the implication, regenerate
checks after independent mathematical/prose review. No canonical files edited.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
