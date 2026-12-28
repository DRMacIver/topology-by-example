/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Order.Interval.Set.Defs
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Basic.Finite.Prod
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.EquivFin

/-!
# Finite permutations that follow a permutation of the natural numbers

A stem of height `k` is a permutation of `{0, …, k - 1}`, given by its graph. A number `m` is a cut
of a partial function when the function maps `{0, …, m - 1}` to itself. A stem `f` *follows* a
permutation `F` on a set `B` from `k` on when each cut of `f` from `k` on is a cut of `F`, and
`F⁻¹ ∘ f` preserves membership in `B` from `k` on. So `f` and `F` map each block of `B` between two
such cuts to the same set.

These are the finite conditions with which Shelah and Steprans build a tower of permutations that
defines an automorphism of `𝒫(ω)/fin`. Their conditions also contain a set of cuts, which is not
needed here.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.Tower

/-- The number `m` is a cut of `f`: the relation maps `{0, …, m - 1}` to itself. -/
def Cut (f : ℕ → ℕ → Prop) (m : ℕ) : Prop := ∀ i < m, ∃ j < m, f i j

/-- The graph of an injective function. -/
structure Inj (f : ℕ → ℕ → Prop) : Prop where
  func : ∀ {i j j'}, f i j → f i j' → j = j'
  inj : ∀ {i i' j}, f i j → f i' j → i = i'

/-- The graph of a permutation of `{0, …, k - 1}`. -/
structure IsStem (k : ℕ) (f : ℕ → ℕ → Prop) : Prop extends Inj f where
  lt : ∀ {i j}, f i j → i < k ∧ j < k
  cut : Cut f k

/-- From `k` on, `f` follows `F` on the set `B`. -/
def Follows (k : ℕ) (f F : ℕ → ℕ → Prop) (B : Set ℕ) : Prop :=
  (∀ m, k ≤ m → Cut f m → Cut F m) ∧
    ∀ i, k ≤ i → ∀ x j, f i x → F j x → (i ∈ B ↔ j ∈ B)

variable {f g h F G : ℕ → ℕ → Prop} {B B' : Set ℕ} {k m n : ℕ}

/-- Cuts remain in larger relations. -/
theorem Cut.mono (hc : Cut f m) (h : ∀ i j, f i j → g i j) : Cut g m := fun i hi ↦
  let ⟨j, hj, hf⟩ := hc i hi
  ⟨j, hj, h _ _ hf⟩

/-- An injective function maps the numbers below a cut onto the numbers below it. -/
theorem Cut.exists_preimage (hc : Cut f m) (hf : Inj f) {x : ℕ} (hx : x < m) :
    ∃ i < m, f i x := by
  choose φ hφ using fun i : Fin m ↦ hc i i.isLt
  let ψ (i : Fin m) : Fin m := ⟨φ i, (hφ i).1⟩
  have hψ : Function.Injective ψ := fun i j hij ↦ by
    have : φ i = φ j := congrArg Fin.val hij
    exact Fin.ext (hf.inj (hφ i).2 (this ▸ (hφ j).2))
  obtain ⟨i, hi⟩ := Finite.surjective_of_injective hψ ⟨x, hx⟩
  have hx' : φ i = x := congrArg Fin.val hi
  exact ⟨i, i.isLt, hx' ▸ (hφ i).2⟩

/-- An injective function maps the numbers from a cut on to numbers from the cut on. -/
theorem Cut.le_of_le (hc : Cut f m) (hf : Inj f) {i x : ℕ} (h : f i x) (hi : m ≤ i) : m ≤ x := by
  by_contra! hx
  obtain ⟨i', hi', h'⟩ := hc.exists_preimage hf hx
  exact absurd (hf.inj h h') (by omega)

/-- An injective function maps no number from a cut on below the cut. -/
theorem Cut.lt_iff (hc : Cut f m) (hf : Inj f) {i x : ℕ} (h : f i x) : i < m ↔ x < m := by
  refine ⟨fun hi ↦ ?_, fun hx ↦ ?_⟩
  · obtain ⟨j, hj, h'⟩ := hc i hi
    exact hf.func h h' ▸ hj
  · by_contra! hi
    exact absurd (hc.le_of_le hf h hi) (by omega)

/-- The cuts of a stem are not larger than its height. -/
theorem IsStem.cut_le (hf : IsStem k f) (hc : Cut f m) : m ≤ k := by
  by_contra! h
  obtain ⟨j, -, hj⟩ := hc k h
  exact absurd (hf.lt hj).1 (by omega)

/-- Following is inherited by smaller relations. -/
theorem Follows.mono (h : Follows k g F B) (hfg : ∀ i j, f i j → g i j) : Follows k f F B :=
  ⟨fun m hm hc ↦ h.1 m hm (hc.mono hfg), fun i hi x j hf hF ↦ h.2 i hi x j (hfg _ _ hf) hF⟩

/-- Following from `k` on implies following from a larger number on. -/
theorem Follows.of_le (h : Follows k f F B) (hk : k ≤ n) : Follows n f F B :=
  ⟨fun m hm ↦ h.1 m (hk.trans hm), fun i hi ↦ h.2 i (hk.trans hi)⟩

/-- Following depends only on the part from `k` on. -/
theorem Follows.congr (h : Follows k g F B) (hc : ∀ m, k ≤ m → Cut f m → Cut g m)
    (hfg : ∀ i, k ≤ i → ∀ j, f i j → g i j) : Follows k f F B :=
  ⟨fun m hm hf ↦ h.1 m hm (hc m hm hf), fun i hi x j hf hF ↦ h.2 i hi x j (hfg _ hi _ hf) hF⟩

/-- A part of an injective function follows it. -/
theorem follows_of_sub (hF : Inj F) (h : ∀ i j, f i j → F i j) : Follows k f F B :=
  ⟨fun _ _ hc ↦ hc.mono h, fun i _ x j hf hFj ↦ by rw [hF.inj (h _ _ hf) hFj]⟩

/-- A stem of height `k` follows from `k` on every function with the cut `k`. -/
theorem IsStem.follows (hf : IsStem k f) (hc : Cut F k) : Follows k f F B :=
  ⟨fun _ hm hc' ↦ (hm.antisymm (hf.cut_le hc')) ▸ hc,
    fun _ hi _ _ h _ ↦ absurd (hf.lt h).1 (by omega)⟩

/-- Following can be composed along an increasing chain of functions. -/
theorem Follows.trans (h : Follows k f F B) (h' : Follows n g F B) (hf : IsStem n f)
    (hfg : ∀ i j, f i j → g i j) (hg : Inj g) : Follows k g F B := by
  have hr {i j : ℕ} (hi : i < n) (h : g i j) : f i j := by
    obtain ⟨j', -, hj'⟩ := hf.cut i hi
    exact hg.func h (hfg _ _ hj') ▸ hj'
  refine ⟨fun m hm hc ↦ ?_, fun i hi x j hx hj ↦ ?_⟩
  · rcases le_or_gt n m with hn | hn
    · exact h'.1 m hn hc
    · refine h.1 m hm fun i hi ↦ ?_
      obtain ⟨j, hj, hij⟩ := hc i hi
      exact ⟨j, hj, hr (hi.trans hn) hij⟩
  · rcases le_or_gt n i with hn | hn
    · exact h'.2 i hn x j hx hj
    · exact h.2 i hi x j (hr hn hx) hj

/-- If `f` follows a permutation `F`, and `F` follows `G`, then `f` follows `G`. -/
theorem Follows.comp (h : Follows k f F B) (h' : Follows k F G B) (hf : Inj f) (hF : Inj F)
    (hs : ∀ x, ∃ i, F i x) (hfk : Cut f k) (hFk : Cut F k) : Follows k f G B := by
  refine ⟨fun m hm hc ↦ h'.1 m hm (h.1 m hm hc), fun i hi x j hx hj ↦ ?_⟩
  obtain ⟨l, hl⟩ := hs x
  have hxk := hfk.le_of_le hf hx hi
  have hlk : k ≤ l := by
    by_contra! hlt
    exact absurd ((hFk.lt_iff hF hl).mp hlt) (by omega)
  exact (h.2 i hi x l hx hl).trans (h'.2 l hlk x j hl hj)

/-- For a stem only the part of the set below its height matters. -/
theorem Follows.congr_set (h : Follows k f F B) (hf : IsStem n f) (hF : Inj F) (hc : Cut F n)
    (hB : ∀ i < n, i ∈ B ↔ i ∈ B') : Follows k f F B' :=
  ⟨h.1, fun i hi x j hx hj ↦ by
    rw [← hB i (hf.lt hx).1, ← hB j ((hc.lt_iff hF hj).mpr (hf.lt hx).2)]
    exact h.2 i hi x j hx hj⟩

/-- The stem `f` of height `k`, continued by `G`. -/
def glue (k : ℕ) (f G : ℕ → ℕ → Prop) (i j : ℕ) : Prop := f i j ∨ k ≤ i ∧ G i j

/-- Continuing a stem by a stem with a cut at its height gives a stem. -/
theorem IsStem.glue (hf : IsStem k f) (hG : IsStem n G) (hc : Cut G k) :
    IsStem n (glue k f G) := by
  have hkn := hG.cut_le hc
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
  · rintro i j j' (h | ⟨h, h1⟩) (h' | ⟨h', h1'⟩)
    exacts [hf.func h h', absurd (hf.lt h).1 (by omega), absurd (hf.lt h').1 (by omega),
      hG.func h1 h1']
  · rintro i i' j (h | ⟨h, h1⟩) (h' | ⟨h', h1'⟩)
    · exact hf.inj h h'
    · exact absurd (hf.lt h).2 (by have := hc.le_of_le hG.toInj h1' h'; omega)
    · exact absurd (hf.lt h').2 (by have := hc.le_of_le hG.toInj h1 h; omega)
    · exact hG.inj h1 h1'
  · rintro i j (h | ⟨h, h1⟩)
    · have := hf.lt h
      omega
    · exact hG.lt h1
  · intro i hi
    rcases lt_or_ge i k with h | h
    · obtain ⟨j, hj, h'⟩ := hf.cut i h
      exact ⟨j, by omega, .inl h'⟩
    · obtain ⟨j, hj, h'⟩ := hG.cut i hi
      exact ⟨j, hj, .inr ⟨h, h'⟩⟩

/-- From `k` on, the cuts of a continued stem are cuts of the continuation. -/
theorem cut_of_glue (hf : IsStem k f) (hc : Cut G k) (hm : k ≤ m) (h : Cut (glue k f G) m) :
    Cut G m := by
  intro i hi
  rcases lt_or_ge i k with h' | h'
  · obtain ⟨j, hj, hG⟩ := hc i h'
    exact ⟨j, by omega, hG⟩
  · obtain ⟨j, hj, h | h⟩ := h i hi
    · exact absurd (hf.lt h).1 (by omega)
    · exact ⟨j, hj, h.2⟩

/-- From `k` on, a continued stem follows what its continuation follows. -/
theorem Follows.glue (h : Follows k G F B) (hf : IsStem k f) (hc : Cut G k) :
    Follows k (glue k f G) F B :=
  h.congr (fun _ hm ↦ cut_of_glue hf hc hm) fun _ hi _ h' ↦
    h'.elim (fun h ↦ absurd (hf.lt h).1 (by omega)) And.right

/-- From `k` on, a stem follows a continuation of another stem by the same stem. -/
theorem follows_glue (hf : IsStem k f) (hG : Inj G) (hc : Cut G k) :
    Follows k G (Tower.glue k f G) B := by
  refine ⟨fun m hm h i hi ↦ ?_, fun i hi x j hx hj ↦ ?_⟩
  · rcases lt_or_ge i k with h' | h'
    · obtain ⟨j, hj, h⟩ := hf.cut i h'
      exact ⟨j, by omega, .inl h⟩
    · obtain ⟨j, hj, h⟩ := h i hi
      exact ⟨j, hj, .inr ⟨h', h⟩⟩
  · rcases hj with h | ⟨-, h⟩
    · exact absurd (hf.lt h).2 (by have := hc.le_of_le hG hx hi; omega)
    · rw [hG.inj hx h]

/-- The identity on `{0, …, n - 1}` is a stem with all possible cuts. -/
theorem isStem_id (n : ℕ) : IsStem n fun i j ↦ i = j ∧ i < n where
  func h h' := h.1 ▸ h'.1
  inj h h' := h.1.trans h'.1.symm
  lt h := ⟨h.2, h.1 ▸ h.2⟩
  cut i hi := ⟨i, hi, rfl, hi⟩

/-- Every number up to `n` is a cut of the identity on `{0, …, n - 1}`. -/
theorem cut_id (h : m ≤ n) : Cut (fun i j ↦ i = j ∧ i < n) m := fun i hi ↦
  ⟨i, hi, rfl, by omega⟩

/-- A stem is finite. -/
theorem IsStem.finite (hf : IsStem k f) : {p : ℕ × ℕ | f p.1 p.2}.Finite :=
  ((Set.finite_Iio k).prod (Set.finite_Iio k)).subset fun _ h ↦ hf.lt h

end TopologyByExample.Forcing.Tower
