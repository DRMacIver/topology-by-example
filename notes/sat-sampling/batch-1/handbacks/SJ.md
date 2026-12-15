# Hand-back: parcel SJ (new spaces of R2-J-locally-relatively-compact)

Status: both spaces done and staged (KL: `khalimsky-omega-one-open`; E: `sequence-line-preimage-in-beta-d`).

## Space KL: `khalimsky-omega-one-open` (staged)

- Not in `content/` under another name (`khalimsky-omega-one` is `omega_1 + 1`; `omega-one-tail-khalimsky-omega-one` and
  `open-nat-khalimsky-omega-one` are different spaces). Not an operator expression over recorded spaces (there is no
  open-subspace operator), so it is added as a base space.
- Lean: `lean/TopologyByExample/Wip/SatSJKL.lean`, `TopologyByExample.KhalimskyOmegaOneOpen` (the subtype of
  `KhalimskyOmegaOne` of points other than `top`). Builds with no warnings. Key idea: the identity from `OmegaOne`
  (order topology) is a continuous surjection (every successor is isolated in the order topology), giving countable
  compactness and the compactness of the segments `[0, a]`, which are closed neighbourhoods (a even) and so give LRC.
  First countability: principal neighbourhood filters at non-limit points, a basis indexed by `Iio lambda` at limits.
  Connectedness: union of the segments through `0` (reuses `isPreconnected_seg`). Locally connected, scattered: inherited
  from `KhalimskyOmegaOne` (open subspace; scatteredness by hand).
- Values asserted (all `status: lean`): `countably-compact`, `first-countable`, `locally-relatively-compact`,
  `scattered`, `connected`, `locally-connected` true; `lindelof`, `r0` false. `remaining` then settles every witnessed
  literal of the brief (strongly-connected via connected+locally connected+scattered; t0 via scattered; ~t1 via
  t1 -> r0; countably-metacompact, pseudocompact, weakly-locally-compact, ~hemicompact, ~menger, ~markov-menger,
  ~sigma-* all derived). Locally-connected is asserted only as the input of the strongly-connected derivation.
- Scratch generator check: passes (the generator refuses a staged space whose module is under `Wip/`, so in the scratch
  copy I dropped `module:` from the index and imported `TopologyByExample.Wip.SatSJKL` by hand; built a cut-down scratch
  with only the khalimsky-omega-one-open blocks; deleted afterwards).
- Integrator: move `Wip/SatSJKL.lean` to `lean/TopologyByExample/Spaces/KhalimskyOmegaOneOpen.lean` (module line in the
  index, namespace unchanged), add to `lean/TopologyByExample.lean`, promote with `new_space.py --promote`.
  The row uses the staged theorem `connected-strongly-paracompact-implies-lindelof` (warning from `--check`).
  The brief says "connected" is not derived by LRC alone etc.; nothing else needed.
- Header note: Lean file header follows the brief (owner's header + Claude disclosure).

## What was wrong, missing or slow in the brief (for the other space briefs)

- `new_space.py` writes a stub Lean file `Wip/<CamelId>.lean` and an index with `lean: null`; the brief wants
  `Wip/SatSJ*.lean`. I deleted the stub and set `lean.module: TopologyByExample.Wip.SatSJKL` by hand. Say so in the
  brief ("delete the stub, point the index at your module").
- `gen_content_check.py` refuses to run (`2 problem(s); not generating`) while any staged space's module is under `Wip/`
  (it reports it as a content problem). The CONDITIONS scratch recipe does not work for new spaces as written: drop the
  `module:` line from the scratch copy of the index, import the Wip module by hand, and build only the shard
  (`Spaces07.lean` here) cut down to the space's blocks.
- The scratch recipe also trips over an unrelated problem if the sat-J theorem is copied
  (`hofmann-lawson-space/locally-relatively-compact.md` is "recorded as unknown, but ... derives it"): copy only your own
  parcel's theorems into the scratch content, or the generator refuses.
- `uv run python -m topology_by_example.remaining <id>` and `new_space.py --check` take over a minute each (they load all
  of `staging/theory/*`); run them once, not repeatedly.
- The brief's "witnessed literals" include many derivable ones; after asserting the base values `remaining` shows which are
  settled. Better to say: assert only what `remaining` lists as unknown after the base ones.
- `locally-connected` is not in the brief's literal list but is needed to derive `strongly-connected`.

## Space E: `sequence-line-preimage-in-beta-d` (staged)

- Not in `content/` under another name; `stone-cech-omega-one`, `beta-nat` spaces are different. It is not an operator
  expression over recorded spaces (no Stone-Cech-preimage operator), so a base space.
- Lean: `lean/TopologyByExample/Wip/SatSJE.lean`, `TopologyByExample.SequenceLinePreimageInBetaD`: the subtype of
  `Ultrafilter DiagonalSequenceLine` (which is `beta D` for the discrete set `D`) where the extension
  `sequenceLineExtension := Ultrafilter.extend (coe : X -> OnePoint X)` is not `infty`. Builds with no warnings.
  Proved: `t2Space`, `locallyCompactSpace` (open subspace; `isOpen_good`), `extremallyDisconnected` (dense subspace of the
  ED space `Ultrafilter X`, via the library's `of_isInducing_of_denseRange` and `extremallyDisconnected_ultrafilter`),
  `not_countablyMetacompactSpace` (closed continuous surjection `proj` onto the diagonal sequence line, then the same
  argument as `DiagonalSequenceLine.not_countablyMetacompactSpace`, redone for the images of the open supersets using the
  public `high`, `high_closed`, `high_empty`, `ground_sdiff_countable`), `not_pseudocompactSpace`, `not_mk_lt_continuum`.
- Values asserted (`status: lean`): `t2`, `locally-compact`, `extremally-disconnected` true; `countably-metacompact`,
  `pseudocompact`, `cardinality-less-than-c` false; condition `nonempty`. `remaining` then derives every witnessed literal
  (basically-disconnected, f-space, core-compact, LRC, zero-dimensional, no nontrivial convergent sequence via
  ED+T2 => sequentially discrete, not lindelof/metacompact/paracompact/strongly-paracompact/countably-paracompact).
  `nontrivial` is not asserted (not needed).
- The brief's literal `~lindelof` for E is derived through `regular-lindelof-implies-paracompact` (not through the staged
  sat-J theorem); `--check` warns that the row uses staged theorems
  `basically-disconnected-connected-implies-strongly-connected` and `f-space-path-connected-implies-strongly-connected`
  (other parcels' records, which need promoting together).
- Integrator: move `Wip/SatSJE.lean` to `lean/TopologyByExample/Spaces/SequenceLinePreimageInBetaD.lean`, update the
  index `module:`, add to `lean/TopologyByExample.lean`, promote. The file imports `Spaces.DiagonalSequenceLine`, whose
  header names Deklan Webster as author; my header names the owner and carries the Claude disclosure as the brief asks.
- Difference from the results file: none (the check file's repair for zero-dimensionality is not needed: it is derived
  from `t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional`).

## Files created or changed

- `lean/TopologyByExample/Wip/SatSJKL.lean`, `lean/TopologyByExample/Wip/SatSJE.lean`
- `staging/spaces/khalimsky-omega-one-open/` (index.md and 8 value files)
- `staging/spaces/sequence-line-preimage-in-beta-d/` (index.md and 6 value files)
- this file. The `new_space.py` stubs `Wip/KhalimskyOmegaOneOpen.lean` and `Wip/SequenceLinePreimageInBetaD.lean` were deleted.
- No theorem records (the brief's spaces needed none; the sat-J theorem was not touched).
