# Parcel R: validator and grid changes for the new properties

Brief for one agent. Size: **small**. Depends on: nothing (can run at once, in parallel with F0).

Read: research §5.4; `src/topology_by_example/content.py` (`validate_content` around the cross-id
checks, `grid`, `_flag`, `_BOOK_VALUE`, `_pibase_value`); `content/README.md` "Properties" and "The grid
rule"; the tests `tests/test_content*.py` and fixtures.

## Changes

1. **Negated π-Base cross-id.** Allow `cross_ids: {pi-base: "~P000056"}` on a property: the validator
   accepts it when the book–π-Base crosswalk maps the property's book id to exactly that negated literal
   (today it requires a single positive id); `_pibase_value` negates π-Base's value. Needed by second
   category.
2. **`book_bundles`.** A new optional property field, a list of property ids (in practice `[t2]`):
   the book's column is this property *and* those. The validator then expects the Mathlib crosswalk's
   expression for the book id to be the conjunction (as recorded: `ExtremallyDisconnected X ∧ T2Space X`,
   `T2Space X ∧ TopologicalSpace.IsTopologicalBasis {…}`) and the π-Base crosswalk's `conjunction` to be
   [own π-Base id, those ids'], instead of equality; `grid` compares the book's mark with our value ∧ the
   bundled properties' values. Needed by semiregular and extremally disconnected. Document it in
   `content/README.md`.
3. **Book dashes.** In `grid`, read a book dash (`inapplicable`) as `false` (the owner's rule: a property
   of a subclass of spaces is false outside it), flagging only where we say true. Check first that no
   existing cell changes (`content grid --format json` before and after: same flags); document it.

Each with unit tests on synthetic fixtures (never book or π-Base data). The alternative to 2 and 3 is to
pin 17 differences (research §5.4); ask the coordinator before choosing it.

## Done when

`uv run pytest` passes; the README documents the three rules.
