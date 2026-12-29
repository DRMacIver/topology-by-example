/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Coding
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.PPoint.LimitReflect
public import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.Submodels.CountableModel

/-!
# Conditions which code something on each row of an almost disjoint family

Let the rows of `B` form a tower and let the rows of `A` lie in the successive differences. We
consider the partial functions from `ω` to `2` whose domain is almost disjoint from some row of `B`,
and which satisfy a requirement on each row of `A`. We suppose that a requirement concerns almost
all numbers of its row only, and that it allows new values on the row, all equal to one number which
depends on the row.

Such a function can be changed at finitely many places, and can be extended to be defined almost
everywhere on a given row of `A`. If a set of conditions is dense and open, then every condition
which is not defined on a finite set `F` has an extension which is not defined on `F` either, such
that all further extensions defined on `F` belong to the set. The union of an increasing sequence
of conditions is a condition if it is not defined on a row `δ` of `B`, and is defined almost
everywhere on all earlier rows of `A` by some member of the sequence.

* `RowCoding`: the sets of conditions.
* `RowCoding.exists_decide`, `RowCoding.exists_decided`: the extensions.
* `RowCoding.mem_of_rows`: the unions.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing PPointLimit

/-- The set `P` consists of the trees of the partial functions which are not defined on some row of
the tower `B` and satisfy the requirements `Q l` for the rows of `A`. -/
structure RowCoding (V : Set ZFSet.{u}) [TransitiveModel V] (B A e P : ZFSet.{u})
    (Q : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  memB : B ∈ V
  memA : A ∈ V
  meme : e ∈ V
  memC : P ∈ V
  code : IsCode e
  tower : IsTower V (aleph1In V) B A .unbounded
  mem_iff : ∀ {p}, p ∈ P ↔ p ∈ V ∧ p ⊆ rndBinSeqs.{u} ∧
    (∀ s ∈ rndBinSeqs.{u}, s ∉ p → ∃ k ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      ZFSet.pair k (ZFSet.pair b s) ∈ e) ∧
    (∀ k ∈ ZFSet.omega.{u}, ¬(Has e p k ∅ ∧ Has e p k (zfNat 1))) ∧
    (∃ i ∈ aleph1In V, Ev fun k ↦ ZFSet.pair i k ∈ B → Free e p k) ∧ ∀ l ∈ aleph1In V, Q l p
  /-- The function without values is a condition. -/
  one_mem : rndBinSeqs.{u} ∈ P
  /-- A requirement remains true if almost all values on the row are old or equal to `c`. -/
  row : ∀ l ∈ aleph1In V, ∃ c ∈ zfNat.{u} 2, ∀ p q, Q l p →
    (∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ A → ∀ b ∈ zfNat.{u} 2,
      Has e q (zfNat k) b → Has e p (zfNat k) b ∨ b = c) → Q l q

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B A e P p q r F w k b i l θ N : ZFSet.{u}}
  {Q : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A set of conditions that is dense below `p` and open. -/
structure Open (C p E : ZFSet.{u}) : Prop where
  sub : E ⊆ C
  down : ∀ r ∈ E, ∀ s ∈ C, s ⊆ r → s ∈ E
  dense : ∀ r ∈ C, r ⊆ p → ∃ s ∈ E, s ⊆ r

/-- The weakest extension of `r` with values on `F` given by `v`. -/
def Corner (C e r F v q : ZFSet.{u}) : Prop :=
  q ⊆ r ∧ (∀ k ∈ F, ¬Free e q k) ∧
    ∀ s ∈ C, s ⊆ r → (∀ k ∈ F, ¬Free e s k ∧ (k ∈ v ↔ Has e s k (zfNat 1))) → s ⊆ q

/-- A tree with a value at `k` is not free there. -/
theorem not_free : ¬Free e p k ↔ Has e p k ∅ ∨ Has e p k (zfNat 1) := by
  constructor
  · intro h
    by_contra! hn
    refine h fun b hb ↦ ?_
    rcases mem_zfNat_two_iff.mp hb with rfl | rfl
    · exact hn.1
    · exact hn.2
  · rintro (h | h) hf
    · exact hf _ empty_mem_zfNat_two h
    · exact hf _ zfNat_one_mem_two h

/-- The function without values has no value. -/
theorem not_has_rndBinSeqs : ¬Has e rndBinSeqs.{u} k b := fun ⟨_, hs, _, h⟩ ↦ h hs

/-- A value of the limit of a sequence is a value of one of its members. -/
theorem Has.of_limit {r : ℕ → ZFSet.{u}} (hq : ∀ s, s ∈ q ↔ s ∈ rndBinSeqs.{u} ∧ ∀ n, s ∈ r n)
    (h : Has e q k b) : ∃ n, Has e (r n) k b := by
  obtain ⟨s, hs, hse, hn⟩ := h
  by_contra! h
  exact hn ((hq s).mpr ⟨hs, fun i ↦ by_contra fun hi ↦ h i ⟨s, hs, hse, hi⟩⟩)

namespace RowCoding

variable (S : RowCoding V B A e P Q)

include S

/-- Conditions consist of finite binary sequences. -/
theorem sub_one (hp : p ∈ P) : p ⊆ rndBinSeqs.{u} := (S.mem_iff.mp hp).2.1

/-- A condition does not have two values at the same place. -/
theorem single (hp : p ∈ P) (hk : k ∈ ZFSet.omega) (h₀ : Has e p k ∅)
    (h₁ : Has e p k (zfNat 1)) : False := (S.mem_iff.mp hp).2.2.2.1 k hk ⟨h₀, h₁⟩

/-- Extension of conditions in terms of values. -/
theorem subset (hq : q ∈ P) (hp : p ∈ P)
    (h : ∀ k ∈ ZFSet.omega, ∀ b ∈ zfNat.{u} 2, Has e p k b → Has e q k b) : q ⊆ p :=
  subset_of_has (S.sub_one hq) (S.mem_iff.mp hp).2.2.1 S.code h

/-- Some row of the tower is almost disjoint from the domain of a condition. -/
theorem exists_free (hp : p ∈ P) : ∃ i ∈ aleph1In V,
    ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair i (zfNat k) ∈ B → Free e p (zfNat k) :=
  let ⟨i, hi, h⟩ := (S.mem_iff.mp hp).2.2.2.2.1
  ⟨i, hi, ev_iff.mp h⟩

/-- The rows of the tower decrease. -/
theorem row_mono {j : ZFSet.{u}} (hj : j ∈ aleph1In V) (hij : i = j ∨ i ∈ j) :
    ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair j (zfNat k) ∈ B → ZFSet.pair i (zfNat k) ∈ B := by
  rcases hij with rfl | hij
  · exact .of_forall fun _ h ↦ h
  · exact ev_iff.mp (S.tower.1 j hj i hij)

/-- The rows from `δ` on are almost contained in the row `δ`. -/
theorem row_mono_of_notMem {δ : ZFSet.{u}} (hl : l ∈ aleph1In V) (hδ : δ ∈ aleph1In V)
    (h : l ∉ δ) :
    ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ B → ZFSet.pair δ (zfNat k) ∈ B :=
  have ho := isOrdinal_aleph1In (M := V)
  S.row_mono hl ((((ho.mem hl).mem_trichotomous (ho.mem hδ)).resolve_left h).imp_left Eq.symm)

/-- The index of a condition can be increased. -/
theorem index_mono {j : ZFSet.{u}} (hj : j ∈ aleph1In V) (hij : i = j ∨ i ∈ j)
    (h : ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair i (zfNat k) ∈ B → Free e p (zfNat k)) :
    ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair j (zfNat k) ∈ B → Free e p (zfNat k) := by
  filter_upwards [h, S.row_mono hj hij] with k h₁ h₂ h₃
  exact h₁ (h₂ h₃)

/-- Different rows of `A` are almost disjoint. -/
theorem disjoint (hi : i ∈ aleph1In V) (hl : l ∈ aleph1In V) (hne : i ≠ l) :
    ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair i (zfNat k) ∈ A → ZFSet.pair l (zfNat k) ∉ A := by
  have ho := isOrdinal_aleph1In (M := V)
  rcases (ho.mem hi).mem_trichotomous (ho.mem hl) with h | h | h
  · filter_upwards [ev_iff.mp (S.tower.2.2.1 l hl i h), ev_iff.mp (S.tower.2.1 l hl)]
      with k h₁ h₂ h₃ h₄
    exact h₁ h₃ (h₂ h₄)
  · exact (hne h).elim
  · filter_upwards [ev_iff.mp (S.tower.2.2.1 i hi l h), ev_iff.mp (S.tower.2.1 i hi)]
      with k h₁ h₂ h₃ h₄
    exact h₁ h₄ (h₂ h₃)

/-- The tree of a definable partial function is a condition if it satisfies the requirements. -/
theorem tree_mem_of_rows {h : ZFSet.{u} → ZFSet.{u} → Prop} (hh : Definable2 V h)
    (h1 : ∀ k ∈ ZFSet.omega, ¬(h k ∅ ∧ h k (zfNat 1))) (hi : i ∈ aleph1In V)
    (h2 : ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair i (zfNat k) ∈ B → ∀ b ∈ zfNat.{u} 2, ¬h (zfNat k) b)
    (h3 : ∀ l ∈ aleph1In V, Q l (tree e h)) : tree e h ∈ P := by
  refine S.mem_iff.mpr ⟨tree_mem S.meme hh, ZFSet.sep_subset, fun s hs hn ↦ ?_,
    fun k hk ⟨h₀, h₁⟩ ↦ h1 k hk ⟨(has_tree S.code hk empty_mem_zfNat_two).mp h₀,
      (has_tree S.code hk zfNat_one_mem_two).mp h₁⟩, ⟨i, hi, ev_iff.mpr (h2.mono
        fun k hk hkB b hb hh ↦ hk hkB b hb ((has_tree S.code (zfNat_mem_omega k) hb).mp hh))⟩, h3⟩
  by_contra h'
  exact hn (ZFSet.mem_sep.mpr ⟨hs, fun ⟨k, hk, b, hb, hse, _⟩ ↦ h' ⟨k, hk, b, hb, hse⟩⟩)

/-- Changing a condition at finitely many places gives a condition. -/
theorem modify {h : ZFSet.{u} → ZFSet.{u} → Prop} (hp : p ∈ P) (hh : Definable2 V h)
    (h1 : ∀ k ∈ ZFSet.omega, ¬(h k ∅ ∧ h k (zfNat 1)))
    (h2 : ∀ᶠ k : ℕ in Filter.atTop, ∀ b ∈ zfNat.{u} 2, h (zfNat k) b → Has e p (zfNat k) b) :
    tree e h ∈ P := by
  obtain ⟨i, hi, h3⟩ := S.exists_free hp
  refine S.tree_mem_of_rows hh h1 hi ?_ fun l hl ↦ ?_
  · filter_upwards [h3, h2] with k h₁ h₂ hkB b hb hhb
    exact h₁ hkB b hb (h₂ b hb hhb)
  · obtain ⟨c, -, hc⟩ := S.row l hl
    refine hc p _ ((S.mem_iff.mp hp).2.2.2.2.2 l hl) ?_
    filter_upwards [h2] with k h₂ _ b hb hhb
    exact .inl (h₂ b hb ((has_tree S.code (zfNat_mem_omega k) hb).mp hhb))

/-- A condition can be filled, except on `F`, with the values of a set below a given number. -/
theorem exists_fill (hp : p ∈ P) (hF : F ∈ V) (hw : w ∈ V) (m : ℕ) :
    ∃ q ∈ P, q ⊆ p ∧
      (∀ k, k ∈ F ∨ k ∉ zfNat m → Free e p k → k ∈ ZFSet.omega → Free e q k) ∧
      ∀ k ∈ zfNat.{u} m, k ∉ F → Free e p k →
        (k ∈ w → Has e q k (zfNat 1)) ∧ (k ∉ w → Has e q k ∅) := by
  have hpV := trans S.memC hp
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have hmV : zfNat.{u} m ∈ V := trans omega_mem (zfNat_mem_omega m)
  have hhas := definable_has S.meme
  have hfr := definable_free S.meme
  let h k b := Has e p k b ∨ (k ∈ zfNat.{u} m ∧ k ∉ F ∧ Free e p k ∧
    ((k ∈ w ∧ b = zfNat 1) ∨ (k ∉ w ∧ b = ∅)))
  have hh : Definable2 V h := by unfold h; zfdef [hhas, hfr]
  have hq : tree e h ∈ P := by
    refine S.modify hp hh (fun k hk ⟨h₀, h₁⟩ ↦ ?_) ?_
    · rcases h₀ with h₀ | ⟨-, -, hf, ⟨-, h₀⟩ | ⟨h₀, -⟩⟩
      · rcases h₁ with h₁ | ⟨-, -, hf, -⟩
        · exact S.single hp hk h₀ h₁
        · exact hf _ empty_mem_zfNat_two h₀
      · exact zfNat_one_ne_empty h₀.symm
      · rcases h₁ with h₁ | ⟨-, -, -, ⟨h₁, -⟩ | ⟨-, h₁⟩⟩
        · exact hf _ zfNat_one_mem_two h₁
        · exact h₀ h₁
        · exact zfNat_one_ne_empty h₁
    · filter_upwards [Filter.eventually_ge_atTop m] with k hk b _ hb
      refine hb.resolve_right fun hb ↦ ?_
      exact absurd (zfNat_mem_iff.mp hb.1) (not_lt.mpr hk)
  refine ⟨_, hq, S.subset hq hp fun k hk b hb hh ↦ (has_tree S.code hk hb).mpr (.inl hh),
    fun k hkF hf hk b hb hh ↦ ?_, fun k hk hkF hf ↦ ?_⟩
  · rcases (has_tree S.code hk hb).mp hh with hh | ⟨hm, hn, -⟩
    · exact hf b hb hh
    · exact hkF.elim hn fun h ↦ h hm
  · obtain ⟨k, -, rfl⟩ := mem_zfNat_nat_iff.mp hk
    have hkω := zfNat_mem_omega.{u} k
    exact ⟨fun h ↦ (has_tree S.code hkω zfNat_one_mem_two).mpr (.inr ⟨hk, hkF, hf, .inl ⟨h, rfl⟩⟩),
      fun h ↦ (has_tree S.code hkω empty_mem_zfNat_two).mpr (.inr ⟨hk, hkF, hf, .inr ⟨h, rfl⟩⟩)⟩

/-- A condition can be extended to be defined almost everywhere on a given row of `A`. New values
are needed only on this row and outside a given finite set. -/
theorem exists_decide (hp : p ∈ P) (hF : F ∈ V) (hl : l ∈ aleph1In V) {m : ℕ}
    (hFm : F ⊆ zfNat m) :
    ∃ q ∈ P, q ⊆ p ∧
      (∀ k ∈ ZFSet.omega, (ZFSet.pair l k ∈ A → k ∈ F) → Free e p k → Free e q k) ∧
      ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ A → ¬Free e q (zfNat k) := by
  have hpV := trans S.memC hp
  have hlV := trans aleph1In_mem hl
  have hA := S.memA
  obtain ⟨c, hc2, hc⟩ := S.row l hl
  have hcV : c ∈ V := trans (trans omega_mem (zfNat_mem_omega 2)) hc2
  have hhas := definable_has S.meme
  have hfr := definable_free S.meme
  let h k b := Has e p k b ∨ (ZFSet.pair l k ∈ A ∧ k ∉ F ∧ Free e p k ∧ b = c)
  have hh : Definable2 V h := by unfold h; zfdef [hhas, hfr]
  have hls : insert l l ∈ aleph1In V := isLimitOrdinal_aleph1In.2.2 l hl
  have ho := isOrdinal_aleph1In (M := V)
  have hQ := (S.mem_iff.mp hp).2.2.2.2.2
  obtain ⟨i, hi, h3⟩ := S.exists_free hp
  obtain ⟨j, hj, hij, hlj⟩ : ∃ j ∈ aleph1In V, (i = j ∨ i ∈ j) ∧ l ∈ j := by
    rcases (ho.mem hls).mem_trichotomous (ho.mem hi) with h | h | h
    · exact ⟨i, hi, .inl rfl, (ho.mem hi).isTransitive _ h (ZFSet.mem_insert l l)⟩
    · exact ⟨i, hi, .inl rfl, h ▸ ZFSet.mem_insert l l⟩
    · exact ⟨_, hls, .inr h, ZFSet.mem_insert l l⟩
  have hq : tree e h ∈ P := by
    refine S.tree_mem_of_rows hh (fun k hk ⟨h₀, h₁⟩ ↦ ?_) hj ?_ fun i hi ↦ ?_
    · rcases h₀ with h₀ | ⟨-, -, hf, h₀⟩ <;> rcases h₁ with h₁ | ⟨-, -, hf', h₁⟩
      · exact S.single hp hk h₀ h₁
      · exact hf' _ empty_mem_zfNat_two h₀
      · exact hf _ zfNat_one_mem_two h₁
      · exact zfNat_one_ne_empty (h₁.trans h₀.symm)
    · filter_upwards [S.index_mono hj hij h3, ev_iff.mp (S.tower.2.2.1 j hj l hlj)]
        with k h₁ h₂ hkB b hb hhb
      rcases hhb with hhb | ⟨hA, -⟩
      · exact h₁ hkB b hb hhb
      · exact h₂ hA hkB
    · by_cases hil : i = l
      · subst hil
        refine hc p _ (hQ i hi) (.of_forall fun k _ b hb hhb ↦ ?_)
        exact ((has_tree S.code (zfNat_mem_omega k) hb).mp hhb).imp id fun h ↦ h.2.2.2
      · obtain ⟨c', -, hc'⟩ := S.row i hi
        refine hc' p _ (hQ i hi) ?_
        filter_upwards [S.disjoint hi hl hil] with k h₁ hkA b hb hhb
        exact .inl (((has_tree S.code (zfNat_mem_omega k) hb).mp hhb).resolve_right
          fun h ↦ h₁ hkA h.1)
  refine ⟨_, hq, S.subset hq hp fun k hk b hb hh ↦ (has_tree S.code hk hb).mpr (.inl hh),
    fun k hk hkF hf b hb hh ↦ ?_, ?_⟩
  · rcases (has_tree S.code hk hb).mp hh with hh | ⟨hA, hn, -⟩
    · exact hf b hb hh
    · exact hn (hkF hA)
  · filter_upwards [Filter.eventually_ge_atTop m] with k hk hkA hf'
    have hkF : zfNat k ∉ F := fun h ↦ not_lt.mpr hk (zfNat_mem_iff.mp (hFm h))
    have hkω := zfNat_mem_omega.{u} k
    by_cases hf : Free e p (zfNat k)
    · exact hf' c hc2 ((has_tree S.code hkω hc2).mpr (.inr ⟨hkA, hkF, hf, rfl⟩))
    · exact hf fun b hb hh ↦ hf' b hb ((has_tree S.code hkω hb).mpr (.inl hh))

/-- Put the values of the set `v` on the finite set `F`. -/
theorem exists_put (hp : p ∈ P) (hF : F ∈ V) {v : ZFSet.{u}} (hv : v ∈ V)
    {m : ℕ} (hFm : F ⊆ zfNat m) (hf : ∀ k ∈ F, Free e p k) :
    ∃ q ∈ P, q ⊆ p ∧ (∀ k ∈ ZFSet.omega, k ∉ F → Free e p k → Free e q k) ∧
      ∀ k ∈ F, (k ∈ v → Has e q k (zfNat 1)) ∧ (k ∉ v → Has e q k ∅) := by
  have hE : ZFSet.sep (fun k ↦ k ∉ F) (zfNat.{u} m) ∈ V :=
    sep_mem_of_definable (by zfdef) (trans omega_mem (zfNat_mem_omega m))
  obtain ⟨q, hq, hqp, hfr, h⟩ := S.exists_fill hp hE hv m
  refine ⟨q, hq, hqp, fun k hk hkF hkp ↦ hfr k ?_ hkp hk, fun k hk ↦ h k (hFm hk)
    (fun h ↦ (ZFSet.mem_sep.mp h).2 hk) (hf k hk)⟩
  by_cases hkm : k ∈ zfNat m
  · exact .inl (ZFSet.mem_sep.mpr ⟨hkm, hkF⟩)
  · exact .inr hkm

/-- Among the extensions of a condition with given values on a finite set there is a weakest one. -/
theorem exists_corner (hp : p ∈ P) (hF : F ∈ V) {v : ZFSet.{u}} (hv : v ∈ V)
    {m : ℕ} (hFm : F ⊆ zfNat m) (hf : ∀ k ∈ F, Free e p k) :
    ∃ q ∈ P, q ⊆ p ∧ (∀ k ∈ F, ¬Free e q k) ∧
      ∀ s ∈ P, s ⊆ p → (∀ k ∈ F, ¬Free e s k ∧ (k ∈ v ↔ Has e s k (zfNat 1))) →
        s ⊆ q := by
  obtain ⟨q, hq, hqp, hfr, hval⟩ := S.exists_put hp hF hv hFm hf
  refine ⟨q, hq, hqp, fun k hk ↦ not_free.mpr ?_, fun s hs hsp hsF ↦
    S.subset hs hq fun k hk b hb hh ↦ ?_⟩
  · by_cases hkv : k ∈ v
    · exact .inr ((hval k hk).1 hkv)
    · exact .inl ((hval k hk).2 hkv)
  · by_cases hkF : k ∈ F
    · obtain ⟨hsf, hkv⟩ := hsF k hkF
      by_cases hv : k ∈ v
      · rcases mem_zfNat_two_iff.mp hb with rfl | rfl
        · exact (S.single hq hk hh ((hval k hkF).1 hv)).elim
        · exact hkv.mp hv
      · rcases mem_zfNat_two_iff.mp hb with rfl | rfl
        · exact (not_free.mp hsf).resolve_right fun h ↦ hv (hkv.mpr h)
        · exact (S.single hq hk ((hval k hkF).2 hv) hh).elim
    · have hpf : ¬Free e p k := fun h ↦ hfr k hk hkF h b hb hh
      rcases not_free.mp hpf with h | h <;> rcases mem_zfNat_two_iff.mp hb with rfl | rfl
      · exact h.mono hsp
      · exact (S.single hq hk (h.mono hqp) hh).elim
      · exact (S.single hq hk hh (h.mono hqp)).elim
      · exact h.mono hsp

/-- Remove the values on the finite set `F`. -/
theorem exists_drop (hp : p ∈ P) (hF : F ∈ V) :
    ∃ q ∈ P, ∀ k ∈ ZFSet.omega, ∀ b ∈ zfNat.{u} 2,
      Has e q k b ↔ Has e p k b ∧ k ∉ F := by
  have hpV := trans S.memC hp
  have hhas := definable_has S.meme
  refine ⟨tree e fun k b ↦ Has e p k b ∧ k ∉ F, S.modify hp (by zfdef [hhas])
    (fun k hk h ↦ S.single hp hk h.1.1 h.2.1) (.of_forall fun k b _ h ↦ h.1), fun k hk b hb ↦ ?_⟩
  exact has_tree S.code hk hb

/-- If conditions, together with an auxiliary parameter, can be extended to satisfy an open
relation, then this can be done for all values on a finite set simultaneously. -/
theorem exists_decided {σ : Type*} [Preorder σ] {Γ : σ → ZFSet.{u} → Prop}
    (hΓ : ∀ s r, r ∈ P → r ⊆ p → ∃ s', s ≤ s' ∧ ∃ r' ∈ P, r' ⊆ r ∧ Γ s' r')
    (hmono : ∀ s s' r r', Γ s r → s ≤ s' → r' ∈ P → r' ⊆ r → Γ s' r')
    (hq : q ∈ P) (hqp : q ⊆ p) (hF : F ∈ V) {m : ℕ} (hFm : F ⊆ zfNat m)
    (hf : ∀ k ∈ F, Free e q k) (s : σ) :
    ∃ s', s ≤ s' ∧ ∃ r ∈ P, r ⊆ q ∧ (∀ k ∈ F, Free e r k) ∧
      ∀ t ∈ P, t ⊆ r → (∀ k ∈ F, ¬Free e t k) → Γ s' t := by
  have hFω {k} (hk : k ∈ F) : k ∈ ZFSet.omega := by
    obtain ⟨k, -, rfl⟩ := mem_zfNat_nat_iff.mp (hFm hk)
    exact zfNat_mem_omega k
  let K : Set ZFSet.{u} := {v | v ∈ powersetIn V (zfNat.{u} m)}
  have hK : K.Finite := by
    refine Set.encard_ne_top_iff.mp ?_
    change size _ ≠ ⊤
    rw [size_powersetIn m]
    exact_mod_cast ENat.natCast_ne_top (2 ^ m)
  have key : ∀ K' ⊆ K, K'.Finite → ∃ s', s ≤ s' ∧ ∃ r ∈ P, r ⊆ q ∧
      (∀ k ∈ F, Free e r k) ∧ ∀ t ∈ P, t ⊆ r → (∀ k ∈ F, ¬Free e t k) →
        ∀ v ∈ K', (∀ k ∈ F, k ∈ v ↔ Has e t k (zfNat 1)) → Γ s' t := by
    intro K' hK' hfin
    induction K', hfin using Set.Finite.induction_on with
    | empty => exact ⟨s, le_rfl, q, hq, fun _ h ↦ h, hf, fun _ _ _ _ v hv ↦ hv.elim⟩
    | @insert v K' _ _ ih =>
      obtain ⟨s', hs, r, hr, hrq, hrf, h⟩ := ih fun _ h ↦ hK' (.inr h)
      have hvV : v ∈ V :=
        trans (powersetIn_mem (trans omega_mem (zfNat_mem_omega m))) (hK' (.inl rfl))
      obtain ⟨r₀, hr₀, hr₀r, -, hval⟩ := S.exists_put hr hF hvV hFm hrf
      obtain ⟨s'', hs', r₁, hr₁, hr₁₀, hg⟩ := hΓ s' r₀ hr₀ fun _ h ↦ hqp (hrq (hr₀r h))
      obtain ⟨r₂, hr₂, hhas⟩ := S.exists_drop hr₁ hF
      have hr₂r : r₂ ⊆ r := S.subset hr₂ hr fun k hk b hb hh ↦ (hhas k hk b hb).mpr
        ⟨hh.mono fun _ h ↦ hr₀r (hr₁₀ h), fun hkF ↦ hrf k hkF b hb hh⟩
      refine ⟨s'', hs.trans hs', r₂, hr₂, fun _ h ↦ hrq (hr₂r h), fun k hk b hb hh ↦
        ((hhas k (hFω hk) b hb).mp hh).2 hk, fun t ht htr htf v' hv' hvt ↦ ?_⟩
      rcases hv' with rfl | hv'
      · refine hmono _ _ _ _ hg le_rfl ht (S.subset ht hr₁ fun k hk b hb hh ↦ ?_)
        by_cases hkF : k ∈ F
        · by_cases hkv : k ∈ v'
          · have h1 := ((hval k hkF).1 hkv).mono hr₁₀
            rcases mem_zfNat_two_iff.mp hb with rfl | rfl
            · exact (S.single hr₁ hk hh h1).elim
            · exact (hvt k hkF).mp hkv
          · have h0 := ((hval k hkF).2 hkv).mono hr₁₀
            rcases mem_zfNat_two_iff.mp hb with rfl | rfl
            · exact (not_free.mp (htf k hkF)).resolve_right fun h ↦ hkv ((hvt k hkF).mpr h)
            · exact (S.single hr₁ hk h0 hh).elim
        · exact ((hhas k hk b hb).mpr ⟨hh, hkF⟩).mono htr
      · exact hmono _ _ _ _ (h t ht (fun _ h ↦ hr₂r (htr h)) htf v' hv' hvt) hs' ht fun _ h ↦ h
  obtain ⟨s', hs, r, hr, hrq, hrf, h⟩ := key K (fun _ h ↦ h) hK
  refine ⟨s', hs, r, hr, hrq, hrf, fun t ht htr htf ↦ ?_⟩
  have htV := trans S.memC ht
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have hmV : zfNat.{u} m ∈ V := trans omega_mem (zfNat_mem_omega m)
  have hhas := definable_has S.meme
  exact h t ht htr htf (ZFSet.sep (fun k ↦ Has e t k (zfNat 1)) (zfNat m))
    ((mem_powersetIn hmV).mpr ⟨sep_mem_of_definable (by zfdef [hhas]) hmV, ZFSet.sep_subset⟩)
    fun k hk ↦ ZFSet.mem_sep.trans (and_iff_right (hFm hk))

/-- Every condition can be extended to be defined on a finite set. -/
theorem exists_total {s : ZFSet.{u}} (hs : s ∈ P) (m : ℕ) :
    ∃ t ∈ P, t ⊆ s ∧ ∀ k ∈ zfNat.{u} m, ¬Free e t k := by
  have hE : (∅ : ZFSet.{u}) ∈ V := TransitiveModel.empty_mem _
  obtain ⟨t, ht, hts, -, h⟩ := S.exists_fill hs hE hE m
  refine ⟨t, ht, hts, fun k hk ↦ ?_⟩
  by_cases hf : Free e s k
  · exact not_free.mpr (.inl ((h k hk (ZFSet.notMem_empty k) hf).2 (ZFSet.notMem_empty k)))
  · exact fun h ↦ hf fun b hb hh ↦ h b hb (hh.mono hts)

/-- The values of a condition on a finite set. -/
theorem values_mem {s : ZFSet.{u}} (hs : s ∈ P) (hF : F ∈ V) :
    ZFSet.sep (fun k ↦ Has e s k (zfNat 1)) F ∈ V := by
  have hsV := trans S.memC hs
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have hhas := definable_has S.meme
  exact sep_mem_of_definable (by zfdef [hhas]) hF

/-- If all extensions of `r` defined on the finite set `F` belong to a dense open set of a
submodel, then each of them extends a member of the submodel in the dense set. -/
theorem exists_corner_mem (hm : Model V θ N)
    (hcl : ClosedSections N (P) [P, powersetIn V ZFSet.omega,
      powersetIn V ZFSet.omega] fun ν ↦ Corner P e (ν 1) (ν 2) (ν 3) (ν 0))
    {r s : ZFSet.{u}} (hr : r ∈ P) (hrN : r ∈ N) (hF : F ∈ V) {m : ℕ}
    (hFm : F ⊆ zfNat m) (hf : ∀ k ∈ F, Free e r k) (hs : s ∈ P) (hsr : s ⊆ r)
    (hsF : ∀ k ∈ F, ¬Free e s k) :
    ∃ q ∈ N, q ∈ P ∧ s ⊆ q ∧ q ⊆ r ∧ ∀ k ∈ F, ¬Free e q k := by
  have hω := omega_mem (M := V)
  have hfin {w : ZFSet.{u}} (hw : w ⊆ zfNat m) : w ∈ N := by
    refine hm.finite_mem hrN (Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top ?_ (size_mono hw)))
      fun z hz ↦ elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨r, hrN⟩
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) (hw hz))
    rw [size_zfNat]; exact ENat.natCast_ne_top m
  have hsub {w : ZFSet.{u}} (hwV : w ∈ V) (hw : w ⊆ zfNat m) : w ∈ powersetIn V ZFSet.omega :=
    (mem_powersetIn hω).mpr ⟨hwV, fun k hk ↦
      isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) (hw hk)⟩
  have hv := S.values_mem hs hF
  have hvF : ZFSet.sep (fun k ↦ Has e s k (zfNat 1)) F ⊆ zfNat m := fun k hk ↦
    hFm (ZFSet.mem_sep.mp hk).1
  obtain ⟨q, hqN, hq⟩ := hm.pick (hcl [r, F, _] (.cons ⟨hrN, hr⟩ (.cons ⟨hfin hFm, hsub hF hFm⟩
    (.cons ⟨hfin hvF, hsub hv hvF⟩ .nil)))) (by
      obtain ⟨q, hq, h⟩ := S.exists_corner hr hF hv hFm hf
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, h⟩⟩)
  obtain ⟨hq, hqr, hqF, hmin⟩ := ZFSet.mem_sep.mp hq
  have hiff {k} (hk : k ∈ F) : k ∈ ZFSet.sep (fun k ↦ Has e s k (zfNat 1)) F ↔
      Has e s k (zfNat 1) := ZFSet.mem_sep.trans (and_iff_right hk)
  exact ⟨q, hqN, hq, hmin s hs hsr fun k hk ↦ ⟨hsF k hk, hiff hk⟩, hqr, hqF⟩

/-- A function which is not defined almost everywhere on a row of `A` satisfies the requirement. -/
theorem row_of_free (hl : l ∈ aleph1In V)
    (h : ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ A → Free e q (zfNat k)) : Q l q := by
  obtain ⟨c, -, hc⟩ := S.row l hl
  exact hc _ q ((S.mem_iff.mp S.one_mem).2.2.2.2.2 l hl) (h.mono fun k hk hkA b hb hh ↦
    (hk hkA b hb hh).elim)

/-- An extension of a condition which is defined almost everywhere on a row of `A` satisfies the
requirement. -/
theorem row_of_subset (hl : l ∈ aleph1In V) (hp : p ∈ P) (hqp : q ⊆ p)
    (hq : ∀ k ∈ ZFSet.omega, ¬(Has e q k ∅ ∧ Has e q k (zfNat 1)))
    (h : ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ A → ¬Free e p (zfNat k)) : Q l q := by
  obtain ⟨c, -, hc⟩ := S.row l hl
  refine hc p q ((S.mem_iff.mp hp).2.2.2.2.2 l hl) (h.mono fun k hk hkA b hb hh ↦ .inl ?_)
  have hkω := zfNat_mem_omega.{u} k
  rcases not_free.mp (hk hkA) with h' | h' <;> rcases mem_zfNat_two_iff.mp hb with rfl | rfl
  exacts [h', (hq _ hkω ⟨h'.mono hqp, hh⟩).elim, (hq _ hkω ⟨hh, h'.mono hqp⟩).elim, h']

/-- The intersection of a decreasing sequence of conditions is a condition if it is not defined
almost everywhere on the row `i` of `B`, for each row before `δ` some member is defined almost
everywhere on this row, and the requirements for the rows between `δ` and `i` are satisfied. -/
theorem mem_of_limit {δ : ZFSet.{u}} {r : ℕ → ZFSet.{u}} (hqV : q ∈ V)
    (hq : ∀ s, s ∈ q ↔ s ∈ rndBinSeqs.{u} ∧ ∀ n, s ∈ r n) (hr : ∀ n, r n ∈ P) (hanti : Antitone r)
    (hi : i ∈ aleph1In V)
    (hfree : ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair i (zfNat k) ∈ B → Free e q (zfNat k))
    (hdec : ∀ l ∈ δ, ∃ n, ∀ᶠ k : ℕ in Filter.atTop,
      ZFSet.pair l (zfNat k) ∈ A → ¬Free e (r n) (zfNat k))
    (hQ : (∀ k ∈ ZFSet.omega, ¬(Has e q k ∅ ∧ Has e q k (zfNat 1))) → ∀ l ∈ i, l ∉ δ → Q l q) :
    q ∈ P := by
  have hboth k (hk : k ∈ ZFSet.omega) : ¬(Has e q k ∅ ∧ Has e q k (zfNat 1)) := by
    rintro ⟨h₀, h₁⟩
    obtain ⟨n, h₀⟩ := h₀.of_limit hq
    obtain ⟨n', h₁⟩ := h₁.of_limit hq
    exact S.single (hr (max n n')) hk (h₀.mono (hanti (le_max_left _ _)))
      (h₁.mono (hanti (le_max_right _ _)))
  refine S.mem_iff.mpr ⟨hqV, fun s hs ↦ ((hq s).mp hs).1, fun s hs hn ↦ ?_, hboth,
    ⟨i, hi, ev_iff.mpr hfree⟩, fun l hl ↦ ?_⟩
  · obtain ⟨n, hn⟩ : ∃ n, s ∉ r n := by
      by_contra! h
      exact hn ((hq s).mpr ⟨hs, h⟩)
    exact (S.mem_iff.mp (hr n)).2.2.1 s hs hn
  by_cases hlδ : l ∈ δ
  · obtain ⟨n, hn⟩ := hdec l hlδ
    exact S.row_of_subset hl (hr n) (fun s hs ↦ ((hq s).mp hs).2 n) hboth hn
  by_cases hli : l ∈ i
  · exact hQ hboth l hli hlδ
  refine S.row_of_free hl ?_
  filter_upwards [S.row_mono_of_notMem hl hi hli, ev_iff.mp (S.tower.2.1 l hl), hfree]
    with k h₁ h₂ h₃ hkA
  exact h₃ (h₁ (h₂ hkA))

/-- The intersection of a decreasing sequence of conditions is a condition if almost all members of
the row `i` of `B` stay free, and the function is defined almost everywhere on earlier rows. -/
theorem mem_of_rows {r : ℕ → ZFSet.{u}} (hqV : q ∈ V)
    (hq : ∀ s, s ∈ q ↔ s ∈ rndBinSeqs.{u} ∧ ∀ n, s ∈ r n) (hr : ∀ n, r n ∈ P) (hanti : Antitone r)
    (hi : i ∈ aleph1In V) (hfree : ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair i (zfNat k) ∈ B →
      ∀ n, Free e (r n) (zfNat k))
    (hdec : ∀ l ∈ i, ∃ n, ∀ᶠ k : ℕ in Filter.atTop,
      ZFSet.pair l (zfNat k) ∈ A → ¬Free e (r n) (zfNat k)) : q ∈ P :=
  S.mem_of_limit hqV hq hr hanti hi (hfree.mono fun _ hk hkB c hc h ↦
    let ⟨n, h⟩ := h.of_limit hq
    hk hkB n c hc h) hdec fun _ _ h h' ↦ (h' h).elim

end RowCoding

end TopologyByExample.Forcing.BoundedQSet
