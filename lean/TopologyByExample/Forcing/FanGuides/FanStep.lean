/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Guide
public import TopologyByExample.Forcing.PartitionPromise.State
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Definability.Choice

/-!
# Successors of fans

Let `b` and `v` be a guide for the submodel `N`. We consider fans in `N` for a name `Y` whose
function has values contained in `v` along the path, at all places.

We prove that each such fan has a successor in a late part of its tree, such that the new condition
and the path meet a given dense set, and such that the name of the successor also takes care of one
more given name, from some place on. The choice of the successor uses a tail argument: we choose in
`N` fans below all conditions of the given fan, and take the union of their functions over the
marked initial segments. This union is narrow, hence it is almost contained in `v`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PartitionForcing PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {b v : ℕ → ZFSet.{u}}
  {late : Prop}
  {A B D E F F' H K N S T T' W X Y Y' Z Δ Θ Φ Ψ Ψ' Φ' c e i j k m n r s t w x y z z' θ σ :
    ZFSet.{u}}

/-! ### Definable forms -/

/-- The definition of a fan with all quantifiers in the model. -/
def FanIn (V : Set ZFSet.{u}) [TransitiveModel V] (E A Y Z T F z Ψ Φ : ZFSet.{u}) : Prop :=
  ZFSet.pair T F ∈ E ∧ z ∈ curves V ∧ IsPoint z ∧ Branch T z ∧
  (∀ t ∈ V, ∀ X ∈ V, ∀ X' ∈ V, ZFSet.pair t X ∈ Ψ → ZFSet.pair t X' ∈ Ψ → X = X') ∧
  (∀ t ∈ V, ∀ X ∈ V, ∀ X' ∈ V, ZFSet.pair t X ∈ Φ → ZFSet.pair t X' ∈ Φ → X = X') ∧
  (∀ w ∈ Ψ, ∃ t ∈ finSeqs A, ∃ X ∈ V, w = ZFSet.pair t X) ∧
  (∀ w ∈ Φ, ∃ t ∈ finSeqs A, ∃ X ∈ V, w = ZFSet.pair t X) ∧
  ∀ t ∈ finSeqs A, ∃ S ∈ V, ∃ H ∈ V, ZFSet.pair S H ∈ E ∧ F ⊆ H ∧ Off T z (dom t) S ∧
    ∀ s ∈ finSeqs A, s ⊆ t →
      (∃ X ∈ V, ZFSet.pair s X ∈ Ψ ∧ ZFSet.pair (ZFSet.pair S H) (ZFSet.pair s X) ∈ Y) ∧
        ∃ X ∈ V, ZFSet.pair s X ∈ Φ ∧ ZFSet.pair (ZFSet.pair S H) (ZFSet.pair s X) ∈ Z

/-- The definition of a name with all quantifiers in the model. -/
def NameIn (V : Set ZFSet.{u}) [TransitiveModel V] (E A W j Y : ZFSet.{u}) : Prop :=
  (∀ w ∈ Y, ∃ r ∈ E, ∃ t ∈ finSeqs A, ∃ X ∈ V, w = ZFSet.pair r (ZFSet.pair t X)) ∧
  (∀ r ∈ V, ∀ t ∈ V, ∀ X ∈ V, ZFSet.pair r (ZFSet.pair t X) ∈ Y →
    ZFSet.pair j (ZFSet.pair t X) ∈ W) ∧
  (∀ r ∈ E, ∀ t ∈ finSeqs A, ∃ r' ∈ E, ZFSet.pair r' r ∈ (promisePoset V).le ∧
    ∃ X ∈ V, ZFSet.pair r' (ZFSet.pair t X) ∈ Y) ∧
  (∀ r ∈ V, ∀ r' ∈ E, ∀ t ∈ V, ∀ X ∈ V, ZFSet.pair r (ZFSet.pair t X) ∈ Y →
    ZFSet.pair r' r ∈ (promisePoset V).le → ZFSet.pair r' (ZFSet.pair t X) ∈ Y) ∧
  ∀ r ∈ V, ∀ t ∈ V, ∀ X ∈ V, ∀ X' ∈ V, ZFSet.pair r (ZFSet.pair t X) ∈ Y →
    ZFSet.pair r (ZFSet.pair t X') ∈ Y → X = X'

theorem fanIn_iff (hE : E ∈ V) (hΨ : Ψ ∈ V) (hΦ : Φ ∈ V) :
    FanIn V E A Y Z T F z Ψ Φ ↔ Fan V E A Y Z T F z Ψ Φ := by
  have hp {C x y : ZFSet.{u}} (hC : C ∈ V) (h : ZFSet.pair x y ∈ C) := pair_mem_parts (trans hC h)
  constructor
  · rintro ⟨h1, h2, h2', h3, h4, h5, h6, h7, h8⟩
    refine ⟨h1, trans curves_mem h2, h2', h3,
      fun h h' ↦ h4 _ (hp hΨ h).1 _ (hp hΨ h).2 _ (hp hΨ h').2 h h',
      fun h h' ↦ h5 _ (hp hΦ h).1 _ (hp hΦ h).2 _ (hp hΦ h').2 h h', fun w hw ↦ ?_, fun w hw ↦ ?_,
      fun t ht ↦ ?_⟩
    · obtain ⟨t, ht, X, -, h⟩ := h6 w hw
      exact ⟨t, ht, X, h⟩
    · obtain ⟨t, ht, X, -, h⟩ := h7 w hw
      exact ⟨t, ht, X, h⟩
    · obtain ⟨S, -, H, -, h9, h10, h11, h12⟩ := h8 t ht
      refine ⟨S, H, h9, h10, h11, fun s hs hst ↦ ?_⟩
      obtain ⟨⟨X, -, h13⟩, X', -, h14⟩ := h12 s hs hst
      exact ⟨⟨X, h13⟩, X', h14⟩
  · intro h
    refine ⟨h.cond, mem_curves h.curve h.point, h.point, h.branch, fun t _ X _ X' _ ↦ h.func,
      fun t _ X _ X' _ ↦ h.func', fun w hw ↦ ?_, fun w hw ↦ ?_, fun t ht ↦ ?_⟩
    · obtain ⟨t, ht, X, rfl⟩ := h.sub w hw
      exact ⟨t, ht, X, (hp hΨ hw).2, rfl⟩
    · obtain ⟨t, ht, X, rfl⟩ := h.sub' w hw
      exact ⟨t, ht, X, (hp hΦ hw).2, rfl⟩
    · obtain ⟨S, H, h9, h10, h11, h12⟩ := h.decides t ht
      refine ⟨S, (hp hE h9).1, H, (hp hE h9).2, h9, h10, h11, fun s hs hst ↦ ?_⟩
      obtain ⟨⟨X, h13, h14⟩, X', h15, h16⟩ := h12 s hs hst
      exact ⟨⟨X, (hp hΨ h13).2, h13, h14⟩, X', (hp hΦ h15).2, h15, h16⟩

theorem nameIn_iff (hY : Y ∈ V) : NameIn V E A W j Y ↔ Name V E A W j Y := by
  have hp {r t X : ZFSet.{u}} (h : ZFSet.pair r (ZFSet.pair t X) ∈ Y) : r ∈ V ∧ t ∈ V ∧ X ∈ V :=
    ⟨(pair_mem_parts (trans hY h)).1, pair_mem_parts (pair_mem_parts (trans hY h)).2⟩
  constructor
  · rintro ⟨h1, h2, h3, h4, h5⟩
    refine ⟨fun w hw ↦ ?_, fun h ↦ h2 _ (hp h).1 _ (hp h).2.1 _ (hp h).2.2 h, fun r hr t ht ↦ ?_,
      fun h hr' hle ↦ h4 _ (hp h).1 _ hr' _ (hp h).2.1 _ (hp h).2.2 h hle,
      fun h h' ↦ h5 _ (hp h).1 _ (hp h).2.1 _ (hp h).2.2 _ (hp h').2.2 h h'⟩
    · obtain ⟨r, hr, t, ht, X, -, h⟩ := h1 w hw
      exact ⟨r, hr, t, ht, X, h⟩
    · obtain ⟨r', hr', hle, X, -, h⟩ := h3 r hr t ht
      exact ⟨r', hr', hle, X, h⟩
  · intro h
    refine ⟨fun w hw ↦ ?_, fun r _ t _ X _ ↦ h.width, fun r hr t ht ↦ ?_,
      fun r _ r' hr' t _ X _ h' ↦ h.down h' hr', fun r _ t _ X _ X' _ ↦ h.unique⟩
    · obtain ⟨r, hr, t, ht, X, rfl⟩ := h.sub w hw
      exact ⟨r, hr, t, ht, X, (hp hw).2.2, rfl⟩
    · obtain ⟨r', hr', hle, X, h'⟩ := h.dense r hr t ht
      exact ⟨r', hr', hle, X, (hp h').2.2, h'⟩

/-! ### Choosing fans below all conditions of an interpretation -/

/-- An interpretation of the name `Y` below the condition `(T, F)`: for each finite sequence `t`
there is a stronger condition which decides the name at all initial segments of `t` with the values
of `Ψ`. If `late` holds, then these conditions leave the point `z` after the length of `t`. -/
structure Interp (V : Set ZFSet.{u}) [TransitiveModel V] (late : Prop)
    (E A Y T F z Ψ : ZFSet.{u}) : Prop where
  cond : ZFSet.pair T F ∈ E
  curve : z ∈ V
  point : IsPoint z
  func : ∀ {t X X'}, ZFSet.pair t X ∈ Ψ → ZFSet.pair t X' ∈ Ψ → X = X'
  sub : ∀ w ∈ Ψ, ∃ t ∈ finSeqs A, ∃ X, w = ZFSet.pair t X
  decides : ∀ t ∈ finSeqs A, ∃ S H, ZFSet.pair S H ∈ E ∧ F ⊆ H ∧ S ⊆ T ∧
    (late → Off T z (dom t) S) ∧ ∀ s ∈ finSeqs A, s ⊆ t →
      ∃ X, ZFSet.pair s X ∈ Ψ ∧ ZFSet.pair (ZFSet.pair S H) (ZFSet.pair s X) ∈ Y

/-- A fan is an interpretation. -/
theorem Fan.interp (h : Fan V E A Y Y T F z Ψ Ψ) : Interp V True E A Y T F z Ψ := by
  refine ⟨h.cond, h.curve, h.point, h.func, h.sub, fun t ht ↦ ?_⟩
  obtain ⟨S, H, h1, h2, h3, h4⟩ := h.decides t ht
  exact ⟨S, H, h1, h2, h3.1, fun _ ↦ h3, fun s hs hst ↦ (h4 s hs hst).1⟩

/-- The value `w` consists of an extension `e` of `t` and of a fan `(T', F', z')` for `Y` and `Z`
below a condition of the fan with the point `z`; the new condition and `e` meet the set `D`. -/
def Successor (V : Set ZFSet.{u}) [TransitiveModel V] (late : Prop)
    (E A Y Z D T F z Ψ t w : ZFSet.{u}) : Prop :=
  ∃ e ∈ finSeqs A, ∃ T' ∈ V, ∃ F' ∈ V, ∃ z' ∈ V, ∃ Ψ' ∈ V, ∃ Φ' ∈ V,
    w = ZFSet.pair e (code T' F' z' (ZFSet.pair Ψ' Φ')) ∧ t ⊆ e ∧
    (∃ r ∈ E, ZFSet.pair (ZFSet.pair T' F') r ∈ (promisePoset V).le ∧ ZFSet.pair r e ∈ D) ∧
    F ⊆ F' ∧ T' ⊆ T ∧ (late → Off T z (dom t) T') ∧ (∀ c ∈ F, Branch c z → ¬Branch c z') ∧
    (∀ s ∈ finSeqs A, s ⊆ t → ∃ X ∈ V, ZFSet.pair s X ∈ Ψ ∧
      ZFSet.pair (ZFSet.pair T' F') (ZFSet.pair s X) ∈ Y) ∧
    FanIn V E A Y Z T' F' z' Ψ' Φ'

/-- The set `D` is a dense set of pairs of conditions and finite sequences. -/
def DensePairs (V : Set ZFSet.{u}) [TransitiveModel V] (E A D : ZFSet.{u}) : Prop :=
  ∀ r ∈ E, ∀ t ∈ finSeqs A, ∃ r' ∈ E, ∃ e ∈ finSeqs A, ZFSet.pair r' r ∈ (promisePoset V).le ∧
    t ⊆ e ∧ ZFSet.pair r' e ∈ D

private theorem exists_successor (hE : Stock V E) (hW : Widths V A B K W) (hY : Name V E A W i Y)
    (hZ : Name V E A W j Z) (hYV : Y ∈ V) (hZV : Z ∈ V) (hΨ : Ψ ∈ V)
    (hf : Interp V late E A Y T F z Ψ) (hD : DensePairs V E A D) (ht : t ∈ finSeqs A) :
    ∃ w ∈ V, Successor V late E A Y Z D T F z Ψ t w := by
  obtain ⟨S, H, h1, h2, h3, h3', h4⟩ := hf.decides t ht
  obtain ⟨r, hr, e, he, hle, hte, hrD⟩ := hD _ h1 t ht
  obtain ⟨S₁, H₁, rfl⟩ := exists_pair (hE.sub _ hr)
  have hE' := hE.union h1 hr hle
  have hc := mem_iff.mp (hE.sub _ hE')
  have hle' : (promisePoset V).Le (ZFSet.pair S₁ (H ∪ H₁)) (ZFSet.pair S₁ H₁) :=
    le_of_subset (hE.sub _ hr) hc.1 hc.2 (fun _ h ↦ h) fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  obtain ⟨T', F', z', Ψ', Φ', hΨ', hΦ', h5, h6, h7, h8⟩ :=
    exists_fan hE hW hY hZ hYV hZV hE' hf.curve hf.point
  have hc' := mem_iff.mp (hE.sub _ h8.cond)
  have hle₂ : (promisePoset V).Le (ZFSet.pair T' F') (ZFSet.pair S₁ H₁) :=
    (le_of_subset (hE.sub _ hE') hc'.1 hc'.2 h5 h6).trans hle'
  have hp := pair_mem_parts (trans hE.mem h8.cond)
  have heV := trans (finSeqs_mem_of_mem hW.base) he
  refine ⟨_, pair_mem heV (pair_mem (pair_mem hp.1 hp.2) (pair_mem h8.curve (pair_mem hΨ' hΦ'))),
    e, he, T', hp.1, F', hp.2, z', h8.curve, Ψ', hΨ', Φ', hΦ', rfl, hte, ⟨_, hr, hle₂, hrD⟩,
    fun _ h ↦ h6 (ZFSet.mem_union.mpr (.inl (h2 h))),
    fun _ h ↦ h3 ((le_iff.mp hle).2.2.1 (h5 h)),
    fun h ↦ (h3' h).mono (fun _ h ↦ h) fun _ h ↦ (le_iff.mp hle).2.2.1 (h5 h),
    fun c hc ↦ h7 c (ZFSet.mem_union.mpr (.inl (h2 hc))), fun s hs hst ↦ ?_,
    (fanIn_iff hE.mem hΨ' hΦ').mpr h8⟩
  obtain ⟨X, h9, h10⟩ := h4 s hs hst
  exact ⟨X, (pair_mem_parts (trans hΨ h9)).2, h9, hY.down h10 h8.cond (hle₂.trans hle)⟩

/-- The function `σ` chooses successors, the function `Θ` is narrow and contains the values of the
chosen fans at the marked initial segments, and `Δ` consists of the pairs of a number `n` and a
sequence `s` such that `s` contains the extension chosen for a marked initial segment of length at
least `n`. -/
def Choice (V : Set ZFSet.{u}) [TransitiveModel V] (late : Prop)
    (E A K W Y Z D T F z Ψ σ Θ Δ : ZFSet.{u}) : Prop :=
  (∀ t ∈ finSeqs A, ∃ w ∈ V, ZFSet.pair t w ∈ σ ∧ Successor V late E A Y Z D T F z Ψ t w ∧
    ∀ w' ∈ V, ZFSet.pair t w' ∈ σ → w' = w) ∧
  (∀ t ∈ V, ∀ X ∈ V, ∀ X' ∈ V, ZFSet.pair t X ∈ Θ → ZFSet.pair t X' ∈ Θ → X = X') ∧
  (∃ j ∈ ZFSet.omega.{u}, ∀ t ∈ finSeqs A, ∃ U ∈ V, ZFSet.pair t U ∈ Θ ∧
    ZFSet.pair j (ZFSet.pair t U) ∈ W ∧ ∀ s ∈ K, s ⊆ t → ∀ e ∈ V, ∀ T' ∈ V, ∀ F' ∈ V, ∀ z' ∈ V,
      ∀ Ψ' ∈ V, ∀ Φ' ∈ V, ZFSet.pair s (ZFSet.pair e (code T' F' z' (ZFSet.pair Ψ' Φ'))) ∈ σ →
        ∀ X ∈ V, ZFSet.pair t X ∈ Ψ' → X ⊆ U) ∧
  ∀ n ∈ ZFSet.omega.{u}, ∀ s ∈ finSeqs A, ZFSet.pair n s ∈ Δ ↔ ∃ t ∈ K, t ⊆ s ∧ n ⊆ dom t ∧
    ∃ e ∈ V, ∃ c ∈ V, ZFSet.pair t (ZFSet.pair e c) ∈ σ ∧ e ⊆ s

private theorem exists_choice (hE : Stock V E) (hW : Widths V A B K W) (hY : Name V E A W i Y)
    (hZ : Name V E A W j Z) (hYV : Y ∈ V) (hZV : Z ∈ V) (hTV : T ∈ V) (hFV : F ∈ V) (hΨ : Ψ ∈ V)
    (hDV : D ∈ V) (hi : i ∈ ZFSet.omega.{u}) (hf : Interp V late E A Y T F z Ψ)
    (hD : DensePairs V E A D) :
    ∃ σ ∈ V, ∃ Θ ∈ V, ∃ Δ ∈ V, Choice V late E A K W Y Z D T F z Ψ σ Θ Δ := by
  have hS := finSeqs_mem_of_mem hW.base
  have hB := hW.values
  have hK := hW.marks
  have hWV := hW.mem
  have hEV := hE.mem
  have hzV := hf.curve
  have hle := (promisePoset V).le_mem
  have hCu := curves_mem (V := V)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have hbr := definable_branch (V := V)
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have hsuc : Definable2 V (Successor V late E A Y Z D T F z Ψ) := by
    unfold Successor FanIn Off code IsPoint
    zfdef [hbr]
  obtain ⟨C, hC, hCs⟩ := collection_of_definable hsuc hS
    fun t ht ↦ exists_successor hE hW hY hZ hYV hZV hΨ hf hD ht
  obtain ⟨σ, hσ, hσf, hσs⟩ := exists_selector_of_definable hS hC hsuc hCs
  have hσn := isFunction_of_isFunc hσf
  have hσm {t} (ht : t ∈ finSeqs A) : ZFSet.pair t (apply σ t) ∈ σ :=
    pair_apply_mem hσn ((dom_eq_of_isFunc hσf).symm ▸ ht)
  let Val (t s X : ZFSet.{u}) : Prop := ∃ e ∈ V, ∃ T' ∈ V, ∃ F' ∈ V, ∃ z' ∈ V, ∃ Ψ' ∈ V, ∃ Φ' ∈ V,
    ZFSet.pair s (ZFSet.pair e (code T' F' z' (ZFSet.pair Ψ' Φ'))) ∈ σ ∧ ZFSet.pair t X ∈ Ψ'
  have hVal : Definable3 V Val := by
    unfold Val code
    zfdef
  have huni {t s X X'} (h : Val t s X) (h' : Val t s X') (hs : s ∈ finSeqs A) : X = X' := by
    obtain ⟨e, -, T₁, -, F₁, -, z₁, -, Ψ₁, hΨ₁, Φ₁, hΦ₁, h1, h2⟩ := h
    obtain ⟨e', -, T₂, -, F₂, -, z₂, -, Ψ₂, -, Φ₂, -, h3, h4⟩ := h'
    obtain ⟨-, h5⟩ := ZFSet.pair_inj.mp (hσn.2 _ _ _ h1 h3)
    obtain ⟨-, -, -, h6⟩ := code_inj h5
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h6
    obtain ⟨e'', -, T₃, -, F₃, -, z₃, -, Ψ₃, hΨ₃, Φ₃, hΦ₃, h7, -, -, -, -, -, -, -, h8⟩ := hσs s hs
    rw [apply_eq_of_mem hσn h1] at h7
    obtain ⟨-, -, -, h9⟩ := code_inj (ZFSet.pair_inj.mp h7).2
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h9
    exact ((fanIn_iff hEV hΨ₃ hΦ₃).mp h8).func h2 h4
  have hex {t s} (ht : t ∈ finSeqs A) (hs : s ∈ finSeqs A) : ∃ X ∈ B, Val t s X ∧
      ZFSet.pair i (ZFSet.pair t X) ∈ W := by
    obtain ⟨e, he, T₃, hT₃, F₃, hF₃, z₃, hz₃, Ψ₃, hΨ₃, Φ₃, hΦ₃, h7, -, -, -, -, -, -, -, h8⟩ :=
      hσs s hs
    obtain ⟨S, G, -, -, -, h9⟩ := ((fanIn_iff hEV hΨ₃ hΦ₃).mp h8).decides t ht
    obtain ⟨⟨X, h10, h11⟩, -⟩ := h9 t ht fun _ h ↦ h
    obtain ⟨_, -, _, -, X', hX', h12⟩ := hW.sub _ (hY.width h11)
    obtain rfl := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h12).2).2
    exact ⟨X, hX', ⟨e, trans hS he, T₃, hT₃, F₃, hF₃, z₃, hz₃, Ψ₃, hΨ₃, Φ₃, hΦ₃, h7 ▸ hσm hs, h10⟩,
      hY.width h11⟩
  have hBu : ZFSet.sUnion B ∈ V := sUnion_mem hB
  let IsU (t U : ZFSet.{u}) : Prop := ∀ a ∈ ZFSet.sUnion B, a ∈ U ↔ ∃ s ∈ K, s ⊆ t ∧
    ∃ X ∈ V, Val t s X ∧ a ∈ X
  have hIsU : Definable2 V IsU := by
    unfold IsU
    zfdef [hVal]
  have hP := powersetIn_mem (M := V) hBu
  have hU {t} (ht : t ∈ finSeqs A) : ∃ U ∈ powersetIn V (ZFSet.sUnion B), IsU t U ∧
      ZFSet.pair (insert i i) (ZFSet.pair t U) ∈ W := by
    have htV := trans hS ht
    let U := ZFSet.sep (fun a ↦ ∃ s ∈ K, s ⊆ t ∧ ∃ X ∈ V, Val t s X ∧ a ∈ X) (ZFSet.sUnion B)
    have hUV : U ∈ V := sep_mem_of_definable (by zfdef [hVal]) hBu
    refine ⟨U, (mem_powersetIn hBu).mpr ⟨hUV, ZFSet.sep_subset⟩,
      fun a ha ↦ ZFSet.mem_sep.trans (and_iff_right ha), ?_⟩
    choose f hfB hfV hfW using fun s : {s // s ∈ finSeqs A} ↦ hex ht s.property
    classical
    let g (s : ZFSet.{u}) : ZFSet.{u} := if h : s ∈ finSeqs A then f ⟨s, h⟩ else ∅
    have hg {s} (hs : s ∈ finSeqs A) : g s = f ⟨s, hs⟩ := dite_eq_left hs
    refine hW.sum i hi t ht U hUV g (fun s hs _ ↦ hg (hW.marks_sub hs) ▸ hfW _) fun a ↦
      ⟨fun ha ↦ ?_, fun ⟨s, hs, hst, ha⟩ ↦ ?_⟩
    · obtain ⟨-, s, hs, hst, X, -, hX, haX⟩ := ZFSet.mem_sep.mp ha
      have hs' := hW.marks_sub hs
      exact ⟨s, hs, hst, hg hs' ▸ huni hX (hfV ⟨s, hs'⟩) hs' ▸ haX⟩
    · have hs' := hW.marks_sub hs
      rw [hg hs'] at ha
      exact ZFSet.mem_sep.mpr ⟨ZFSet.mem_sUnion.mpr ⟨_, hfB _, ha⟩, s, hs, hst, _,
        trans hB (hfB ⟨s, hs'⟩), hfV ⟨s, hs'⟩, ha⟩
  let Θ := ZFSet.pairSep IsU (finSeqs A) (powersetIn V (ZFSet.sUnion B))
  let Δ := ZFSet.pairSep (fun n s ↦ ∃ t ∈ K, t ⊆ s ∧ n ⊆ dom t ∧
    ∃ e ∈ V, ∃ c ∈ V, ZFSet.pair t (ZFSet.pair e c) ∈ σ ∧ e ⊆ s) ZFSet.omega (finSeqs A)
  refine ⟨σ, hσ, Θ, pairSep_mem hIsU hS hP, Δ, pairSep_mem (by zfdef) hω hS, fun t ht ↦
    ⟨_, trans hC (apply_mem_codomain hσf ht), hσm ht, hσs t ht,
      fun w' _ h ↦ (apply_eq_of_mem hσn h).symm⟩, fun t _ X _ X' _ h h' ↦ ?_,
    ⟨_, ZFSet.omega_succ hi, fun t ht ↦ ?_⟩, fun n hn s hs ↦ ⟨fun h ↦ ?_, fun h ↦
      ZFSet.mem_pairSep.mpr ⟨n, hn, s, hs, rfl, h⟩⟩⟩
  · obtain ⟨t₁, -, X₁, hX₁, h1, h2⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨t₂, -, X₂, hX₂, h3, h4⟩ := ZFSet.mem_pairSep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
    have h5 := ((mem_powersetIn hBu).mp hX₁).2
    have h6 := ((mem_powersetIn hBu).mp hX₂).2
    exact ZFSet.ext fun a ↦ ⟨fun h ↦ (h4 a (h5 h)).mpr ((h2 a (h5 h)).mp h),
      fun h ↦ (h2 a (h6 h)).mpr ((h4 a (h6 h)).mp h)⟩
  · obtain ⟨U, hUP, h1, h2⟩ := hU ht
    refine ⟨U, trans hP hUP, ZFSet.mem_pairSep.mpr ⟨t, ht, U, hUP, rfl, h1⟩, h2,
      fun s hs hst e he T' hT' F' hF' z' hz' Ψ' hΨ' Φ' hΦ' h3 X hX h4 a ha ↦ ?_⟩
    have hv : Val t s X := ⟨e, he, T', hT', F', hF', z', hz', Ψ', hΨ', Φ', hΦ', h3, h4⟩
    obtain ⟨X₁, hX₁, h5, -⟩ := hex ht (hW.marks_sub hs)
    obtain rfl := huni hv h5 (hW.marks_sub hs)
    exact (h1 a (ZFSet.mem_sUnion.mpr ⟨X, hX₁, ha⟩)).mpr ⟨s, hs, hst, X, hX, hv, ha⟩
  · obtain ⟨n', -, s', -, h1, h2⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    exact h2

/-! ### Submodels which contain the choices -/

/-- The submodel `N` contains the parameters, the choices of successors and the joined names. -/
structure Reflects (V : Set ZFSet.{u}) [TransitiveModel V] (E A K W N : ZFSet.{u}) : Prop where
  stock : E ∈ N
  seqs : finSeqs A ∈ N
  order : (promisePoset V).le ∈ N
  point : ∃ z ∈ N, IsPoint z
  choice : ∀ (late : Prop) {i j Y Z D T F z Ψ}, i ∈ ZFSet.omega.{u} → Name V E A W i Y →
    Name V E A W j Z → Interp V late E A Y T F z Ψ → DensePairs V E A D →
    D ⊆ ZFSet.prod E (finSeqs A) → Y ∈ N → Z ∈ N → D ∈ N → T ∈ N → F ∈ N → z ∈ N → Ψ ∈ N →
      ∃ σ ∈ N, ∃ Θ ∈ N, ∃ Δ ∈ N, Choice V late E A K W Y Z D T F z Ψ σ Θ Δ
  join : ∀ {i j Y Z T F z Ψ Φ m}, Name V E A W i Y → Name V E A W j Z → Fan V E A Y Z T F z Ψ Φ →
    Y ∈ N → Z ∈ N → Ψ ∈ N → Φ ∈ N → m ∈ ZFSet.omega.{u} → m ∈ N →
      ∃ Y' ∈ N, ∃ Ψ' ∈ N, Joined V E A Y Z Ψ Φ m Y' Ψ'

private theorem exists_isPoint : ∃ z ∈ V, IsPoint z := by
  have h0 : (∅ : ZFSet.{u}) ∈ zfNat 2 := zfNat_mem_iff.mpr (by omega : 0 < 2)
  refine ⟨ZFSet.prod ZFSet.omega {∅}, prod_mem omega_mem
    (by simpa using upair_mem (empty_mem V) (empty_mem V)), fun p hp ↦ ?_, fun n hn ↦
      ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩, fun c hc ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hc).2⟩⟩
  obtain ⟨n, hn, c, hc, rfl⟩ := ZFSet.mem_prod.mp hp
  obtain rfl := ZFSet.mem_singleton.mp hc
  exact ZFSet.pair_mem_prod.mpr ⟨hn, h0⟩

/-- All elementary submodels which contain one parameter contain the choices of successors. -/
theorem exists_reflects (hE : Stock V E) (hW : Widths V A B K W) :
    ∃ P ∈ V, ∀ θ N, Model V θ N → P ∈ N → Reflects V E A K W N := by
  have hS := finSeqs_mem_of_mem hW.base
  have hB := hW.values
  have hK := hW.marks
  have hWV := hW.mem
  have hEV := hE.mem
  have hle := (promisePoset V).le_mem
  have h₁ := nodeSets_mem (V := V)
  have h₂ := families_mem (V := V)
  have hCu := curves_mem (V := V)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have hbr := definable_branch (V := V)
  have hTab := prod_mem hEV (prod_mem hS hB)
  have hSB := prod_mem hS hB
  have hES := prod_mem hEV hS
  have hPT := powersetIn_mem (M := V) hTab
  have hPS := powersetIn_mem (M := V) hSB
  have hPE := powersetIn_mem (M := V) hES
  have hvalB {i Y r t X} (hY : Name V E A W i Y) (h : ZFSet.pair r (ZFSet.pair t X) ∈ Y) :
      X ∈ B := by
    obtain ⟨_, -, _, -, _, hX, he⟩ := hW.sub _ (hY.width h)
    exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2).2 ▸ hX
  have hname {i Y} (hY : Name V E A W i Y) (hYV : Y ∈ V) :
      Y ∈ powersetIn V (ZFSet.prod E (ZFSet.prod (finSeqs A) B)) := by
    refine (mem_powersetIn hTab).mpr ⟨hYV, fun w hw ↦ ?_⟩
    obtain ⟨r, hr, t, ht, X, rfl⟩ := hY.sub w hw
    exact ZFSet.pair_mem_prod.mpr ⟨hr, ZFSet.pair_mem_prod.mpr ⟨ht, hvalB hY hw⟩⟩
  have hfan {i j Y Z T F z Ψ Φ} (hY : Name V E A W i Y) (hZ : Name V E A W j Z)
      (hf : Fan V E A Y Z T F z Ψ Φ) (hΨ : Ψ ∈ V) (hΦ : Φ ∈ V) :
      Ψ ∈ powersetIn V (ZFSet.prod (finSeqs A) B) ∧
        Φ ∈ powersetIn V (ZFSet.prod (finSeqs A) B) := by
    refine ⟨(mem_powersetIn hSB).mpr ⟨hΨ, fun w hw ↦ ?_⟩,
      (mem_powersetIn hSB).mpr ⟨hΦ, fun w hw ↦ ?_⟩⟩
    · obtain ⟨t, ht, X, rfl⟩ := hf.sub w hw
      obtain ⟨S, H, -, -, -, h⟩ := hf.decides t ht
      obtain ⟨⟨X', h1, h2⟩, -⟩ := h t ht fun _ h ↦ h
      obtain rfl := hf.func hw h1
      exact ZFSet.pair_mem_prod.mpr ⟨ht, hvalB hY h2⟩
    · obtain ⟨t, ht, X, rfl⟩ := hf.sub' w hw
      obtain ⟨S, H, -, -, -, h⟩ := hf.decides t ht
      obtain ⟨-, X', h1, h2⟩ := h t ht fun _ h ↦ h
      obtain rfl := hf.func' hw h1
      exact ZFSet.pair_mem_prod.mpr ⟨ht, hvalB hZ h2⟩
  have hint {late : Prop} {i Y T F z Ψ} (hY : Name V E A W i Y) (hf : Interp V late E A Y T F z Ψ)
      (hΨ : Ψ ∈ V) : Ψ ∈ powersetIn V (ZFSet.prod (finSeqs A) B) := by
    refine (mem_powersetIn hSB).mpr ⟨hΨ, fun w hw ↦ ?_⟩
    obtain ⟨t, ht, X, rfl⟩ := hf.sub w hw
    obtain ⟨S, H, -, -, -, -, h⟩ := hf.decides t ht
    obtain ⟨X', h1, h2⟩ := h t ht fun _ h ↦ h
    obtain rfl := hf.func hw h1
    exact ZFSet.pair_mem_prod.mpr ⟨ht, hvalB hY h2⟩
  let R₁ (late : Prop) (x y : ZFSet.{u}) : Prop := ∃ Y ∈ V, ∃ Z ∈ V, ∃ D ∈ V,
    ∃ T ∈ V, ∃ F ∈ V, ∃ z ∈ V, ∃ Ψ ∈ V,
      x = ZFSet.pair (code T F z Ψ) (ZFSet.pair D (ZFSet.pair Y Z)) ∧ ∃ σ ∈ V, ∃ Θ ∈ V, ∃ Δ ∈ V,
        y = ZFSet.pair σ (ZFSet.pair Θ Δ) ∧ Choice V late E A K W Y Z D T F z Ψ σ Θ Δ
  let R₂ (x y : ZFSet.{u}) : Prop := ∃ Y ∈ V, ∃ Z ∈ V, ∃ Ψ ∈ V, ∃ Φ ∈ V, ∃ m ∈ V,
    x = ZFSet.pair (ZFSet.pair Y Z) (ZFSet.pair m (ZFSet.pair Ψ Φ)) ∧ ∃ Y' ∈ V, ∃ Ψ' ∈ V,
      y = ZFSet.pair Y' Ψ' ∧ Joined V E A Y Z Ψ Φ m Y' Ψ'
  have hR₁ (late : Prop) : Definable2 V (R₁ late) := by
    unfold R₁ Choice Successor FanIn Off code IsPoint
    zfdef [hbr]
  have hR₂ : Definable2 V R₂ := by
    unfold R₂ Joined Mix
    zfdef
  choose P₁ hP₁ hr₁ using fun late ↦ exists_reflecting (hR₁ late)
    (prod_mem (prod_mem (prod_mem h₁ h₂)
    (prod_mem hCu hPS)) (prod_mem hPE (prod_mem hPT hPT)))
  obtain ⟨P₂, hP₂, hr₂⟩ := exists_reflecting hR₂ (prod_mem (prod_mem hPT hPT)
    (prod_mem hω (prod_mem hPS hPS)))
  obtain ⟨z₀, hz₀, hzp₀⟩ := exists_isPoint (V := V)
  refine ⟨_, pair_mem (pair_mem (pair_mem (hP₁ True) (hP₁ False)) hP₂)
    (pair_mem (pair_mem hEV hS) (pair_mem hle hz₀)), fun θ N hm hP ↦ ?_⟩
  have proj {x y} (h : ZFSet.pair x y ∈ N) : x ∈ N ∧ y ∈ N :=
    elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  have mk {x y} (hx : x ∈ N) (hy : y ∈ N) : ZFSet.pair x y ∈ N :=
    elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2 hx hy
  obtain ⟨hP, hP'⟩ := proj hP
  refine ⟨(proj (proj hP').1).1, (proj (proj hP').1).2, (proj (proj hP').2).1,
    ⟨z₀, (proj (proj hP').2).2, hzp₀⟩, fun late {i j Y Z D T F z Ψ} hi hY hZ hf hD hDs hYN hZN hDN
    hTN hFN hzN hΨN ↦ ?_, fun {i j Y Z T F z Ψ Φ m} hY hZ hf hYN hZN hΨN hΦN hm' hmN ↦ ?_⟩
  · have hPl : P₁ late ∈ N := by
      by_cases h : late
      · exact eq_true h ▸ (proj (proj hP).1).1
      · exact eq_false h ▸ (proj (proj hP).1).2
    have hYV := hm.trans hYN
    have hZV := hm.trans hZN
    have hc := parts_mem (hE.sub _ hf.cond)
    obtain ⟨σ, hσ, Θ, hΘ, Δ, hΔ, h⟩ := exists_choice hE hW hY hZ hYV hZV (hm.trans hTN)
      (hm.trans hFN) (hm.trans hΨN) (hm.trans hDN) hi hf hD
    obtain ⟨y, hy, Y₁, -, Z₁, -, D₁, -, T₁, -, F₁, -, z₁, -, Ψ₁, -, he, σ, -, Θ, -, Δ, -, rfl, h⟩ :=
      hr₁ late θ N hm hPl _ (mk (mk (mk hTN hFN) (mk hzN hΨN)) (mk hDN (mk hYN hZN)))
        (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr hc,
          ZFSet.pair_mem_prod.mpr ⟨mem_curves hf.curve hf.point,
            hint hY hf (hm.trans hΨN)⟩⟩, ZFSet.pair_mem_prod.mpr
              ⟨(mem_powersetIn hES).mpr ⟨hm.trans hDN, hDs⟩,
                ZFSet.pair_mem_prod.mpr ⟨hname hY hYV, hname hZ hZV⟩⟩⟩)
        ⟨_, pair_mem hσ (pair_mem hΘ hΔ), Y, hYV, Z, hZV, D, hm.trans hDN, T, hm.trans hTN, F,
          hm.trans hFN, z, hm.trans hzN, Ψ, hm.trans hΨN, rfl, σ, hσ, Θ, hΘ, Δ, hΔ, rfl, h⟩
    obtain ⟨he₁, he₂⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl, rfl, rfl⟩ := code_inj he₁
    obtain ⟨rfl, he₃⟩ := ZFSet.pair_inj.mp he₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₃
    exact ⟨σ, (proj hy).1, Θ, (proj (proj hy).2).1, Δ, (proj (proj hy).2).2, h⟩
  · have hYV := hm.trans hYN
    have hZV := hm.trans hZN
    have hΨ := hm.trans hΨN
    have hΦ := hm.trans hΦN
    obtain ⟨Y', hY', Ψ', hΨ', h⟩ := exists_joined hEV hW hY hYV hZ hZV hf hΨ hΦ (hm.trans hmN)
    have hff := hfan hY hZ hf hΨ hΦ
    obtain ⟨y, hy, Y₁, -, Z₁, -, Ψ₁, -, Φ₁, -, m₁, -, he, Y', -, Ψ', -, rfl, h⟩ :=
      hr₂ θ N hm (proj hP).2 _ (mk (mk hYN hZN) (mk hmN (mk hΨN hΦN)))
        (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hname hY hYV, hname hZ hZV⟩,
          ZFSet.pair_mem_prod.mpr ⟨hm', ZFSet.pair_mem_prod.mpr hff⟩⟩)
        ⟨_, pair_mem hY' hΨ', Y, hYV, Z, hZV, Ψ, hΨ, Φ, hΦ, m, hm.trans hmN, rfl, Y', hY', Ψ', hΨ',
          rfl, h⟩
    obtain ⟨he₁, he₂⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨rfl, he₃⟩ := ZFSet.pair_inj.mp he₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₃
    exact ⟨Y', (proj hy).1, Ψ', (proj hy).2, h⟩

/-! ### The step -/

omit [TransitiveModel V] in
private theorem seq_eq {s t p : ZFSet.{u}} (hp : IsFunction p) (hs : s ⊆ p) (ht : t ⊆ p)
    (hd : dom s ⊆ dom t) : s ⊆ t := by
  intro q hq
  obtain ⟨a, c, rfl⟩ := hp.1 q (hs hq)
  obtain ⟨c', hc⟩ := mem_dom.mp (hd (mem_dom.mpr ⟨c, hq⟩))
  exact hp.2 _ _ _ (hs hq) (ht hc) ▸ hc

/-- An initial segment of a member of the path is a member of the path. -/
private theorem Guide.eq_path (g : Guide V N A W b v) (ht : t ∈ finSeqs A) {n : ℕ}
    (h : t ⊆ b n) : ∃ l ≤ n, t = b l := by
  obtain ⟨l, hl⟩ := mem_omega_iff.mp (dom_seq ht)
  have hln : l ≤ n := by
    have h' := finSeqs_subset_dom_of_subset h
    rw [hl, g.length] at h'
    exact zfNat_subset_iff.mp h'
  have hf := seq_isFunction (g.seq n)
  exact ⟨l, hln, ZFSet.ext fun x ↦ ⟨fun hx ↦ seq_eq hf h (g.mono hln)
    (by rw [hl, g.length]) hx, fun hx ↦ seq_eq hf (g.mono hln) h
      (by rw [hl, g.length]) hx⟩⟩

/-- **The step.** Each interpretation with values contained in `v` along the path has a successor,
which is a fan in a late part of its tree, and which meets a dense set and takes care of a further
name. -/
theorem exists_step (hm : Model V θ N) (hE : Stock V E) (hW : Widths V A B K W)
    (hN : Reflects V E A K W N) (g : Guide V N A W b v) (hi : i ∈ ZFSet.omega.{u})
    (hj : j ∈ ZFSet.omega.{u}) (hY : Name V E A W i Y) (hZ : Name V E A W j Z)
    (hf : Interp V late E A Y T F z Ψ) (hD : DensePairs V E A D)
    (hDs : D ⊆ ZFSet.prod E (finSeqs A))
    (hYN : Y ∈ N) (hZN : Z ∈ N) (hDN : D ∈ N) (hTN : T ∈ N) (hFN : F ∈ N) (hzN : z ∈ N)
    (hΨN : Ψ ∈ N) (hv : ∀ n X, ZFSet.pair (b n) X ∈ Ψ → X ⊆ v n) (k : ℕ) :
    ∃ T' ∈ N, ∃ F' ∈ N, ∃ z' ∈ N, ∃ Y' ∈ N, ∃ Ψ' ∈ N, (∃ l ∈ ZFSet.omega.{u}, Name V E A W l Y') ∧
      Fan V E A Y' Y' T' F' z' Ψ' Ψ' ∧ (∀ n X, ZFSet.pair (b n) X ∈ Ψ' → X ⊆ v n) ∧ F ⊆ F' ∧
      T' ⊆ T ∧ (late → Off T z (zfNat k) T') ∧ (∀ c ∈ F, Branch c z → ¬Branch c z') ∧
      (∃ n, ∃ r ∈ E, (promisePoset V).Le (ZFSet.pair T' F') r ∧ ZFSet.pair r (b n) ∈ D) ∧
      (∃ m ∈ ZFSet.omega.{u}, Above V m Z Y') ∧ Above V ∅ Y Y' ∧
      ∀ n < k, ∃ X, X ⊆ v n ∧ ZFSet.pair (ZFSet.pair T' F') (ZFSet.pair (b n) X) ∈ Y := by
  obtain ⟨σ, hσ, Θ, hΘ, Δ, hΔ, h1, h2, ⟨j₁, hj₁, h3⟩, h4⟩ :=
    hN.choice late hi hY hZ hf hD hDs hYN hZN hDN hTN hFN hzN hΨN
  have hσV := hm.trans hσ
  have hΘV := hm.trans hΘ
  have hpV {C x y : ZFSet.{u}} (hC : C ∈ V) (h : ZFSet.pair x y ∈ C) := pair_mem_parts (trans hC h)
  have proj {x y} (h : ZFSet.pair x y ∈ N) : x ∈ N ∧ y ∈ N :=
    elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  have hωN : ZFSet.omega.{u} ⊆ N :=
    elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hΘ⟩
  -- the union of the functions of the chosen fans is contained in `v` from some place on
  obtain ⟨n₀, hn₀⟩ := g.covers Θ hΘ j₁ hj₁
    (fun t X X' h h' ↦ h2 t (hpV hΘV h).1 X (hpV hΘV h).2 X' (hpV hΘV h').2 h h') fun t ht ↦ by
      obtain ⟨U, -, h5, h6, -⟩ := h3 t ht
      exact ⟨U, h5, h6⟩
  -- by genericity the path runs through the extension chosen for a late marked sequence
  let M := max n₀ k
  have hMω := zfNat_mem_omega.{u} M
  obtain ⟨n₁, hn₁⟩ := g.generic _ (hm.section_mem hN.seqs hΔ (hωN hMω)) ZFSet.sep_subset
    fun s hs ↦ by
      obtain ⟨t, htK, ht, hst, hMt⟩ := hW.dense s hs _ hMω
      obtain ⟨w, -, h5, ⟨e, he, T', hT', F', hF', z', hz', Ψ', hΨ', Φ', hΦ', rfl, hte, -⟩, -⟩ :=
        h1 t ht
      have hw := hpV hσV h5
      exact ⟨e, ZFSet.mem_sep.mpr ⟨he, (h4 _ hMω e he).mpr ⟨t, htK, hte, hMt, e,
        (pair_mem_parts hw.2).1, _, (pair_mem_parts hw.2).2, h5, fun _ h ↦ h⟩⟩,
          fun _ h ↦ hte (hst h)⟩
  obtain ⟨hbn, hn₁⟩ := ZFSet.mem_sep.mp hn₁
  obtain ⟨t, htK, htb, hMt, e, heV, c, -, h5, heb⟩ := (h4 _ hMω _ hbn).mp hn₁
  have ht := hW.marks_sub htK
  obtain ⟨l, -, rfl⟩ := g.eq_path ht htb
  have hMl : M ≤ l := by
    rw [g.length] at hMt
    exact zfNat_subset_iff.mp hMt
  obtain ⟨w, hwV, h6, hS, h7⟩ := h1 _ ht
  obtain rfl := h7 _ (hpV hσV h5).2 h5
  have hwN := value_mem hm hσ (g.inN l) h5 fun w' h ↦ h7 w' (hpV hσV h).2 h
  obtain ⟨e', he', T', hT', F', hF', z', hz', Ψ', hΨ', Φ', hΦ', he, hte,
    ⟨r, hr, hle, hrD⟩, h8, h8', h9,
    h10, h11, h12⟩ := hS
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨n₂, -, hn₂⟩ := g.eq_path he' heb
  obtain ⟨hTF, hzΨ⟩ := proj (proj hwN).2
  obtain ⟨hTN', hFN'⟩ := proj hTF
  obtain ⟨hzN', hΨΦ⟩ := proj hzΨ
  obtain ⟨hΨN', hΦN'⟩ := proj hΨΦ
  have hf' := (fanIn_iff hE.mem hΨ' hΦ').mp h12
  -- the function for the old name is contained in `v` along the path
  have hv' (n X) (h : ZFSet.pair (b n) X ∈ Ψ') : X ⊆ v n := by
    rcases lt_or_ge n l with hn | hn
    · obtain ⟨X₁, -, h13, h14⟩ := h11 _ (g.seq n) (g.mono hn.le)
      obtain ⟨S, H, h15, h16, h17, h18⟩ := hf'.decides _ (g.seq n)
      obtain ⟨⟨X₂, h19, h20⟩, -⟩ := h18 _ (g.seq n) fun _ h ↦ h
      obtain rfl := hf'.func h h19
      have hc := mem_iff.mp (hE.sub _ h15)
      have hle' := le_of_subset (hE.sub _ hf'.cond) hc.1 hc.2 h17.1 h16
      obtain rfl := hY.unique h20 (hY.down h14 h15 hle')
      exact hv n X h13
    · obtain ⟨U, -, h13, -, h14⟩ := h3 _ (g.seq n)
      exact fun _ ha ↦ hn₀ n ((le_max_left _ _).trans (hMl.trans hn)) U h13
        (h14 _ htK (g.mono hn) _ heV _ hT' _ hF' _ hz' _ hΨ' _ hΦ' h5 X (hpV hΨ' h).2 h ha)
  -- the function for the new name is contained in `v` from some place on
  obtain ⟨m, hm₀⟩ := g.covers Φ' hΦN' j hj (fun _ _ _ ↦ hf'.func') fun t ht ↦ by
    obtain ⟨S, H, -, -, -, h⟩ := hf'.decides t ht
    obtain ⟨-, X, h13, h14⟩ := h t ht fun _ h ↦ h
    exact ⟨X, h13, hZ.width h14⟩
  have hmω := zfNat_mem_omega.{u} m
  obtain ⟨Y', hYN', Ψ₂, hΨN₂, hJ⟩ := hN.join hY hZ hf' hYN hZN hΨN' hΦN' hmω (hωN hmω)
  have hYV := hm.trans hYN
  have hZV := hm.trans hZN
  obtain ⟨hab, hab'⟩ := hJ.above
  refine ⟨T', hTN', F', hFN', z', hzN', Y', hYN', Ψ₂, hΨN₂, hJ.name hW hY hZ hi hj hYV hZV,
    hJ.fan hY hYV hZ hZV hf', fun n U h ↦ ?_, h8, h8', fun h ↦ (h9 h).mono ?_ fun _ h ↦ h, h10,
    ⟨n₂, r, hr, hle, hn₂ ▸ hrD⟩, ⟨_, hmω, hab'⟩, hab, fun n hn ↦ ?_⟩
  · obtain ⟨X, -, X', -, h13, h14, h15⟩ :=
      (hJ.2.2.2 _ (g.seq n) U (hpV (hm.trans hΨN₂) h).2).mp h
    by_cases hd : zfNat m ⊆ dom (b n)
    · rw [h15.eq_union hd]
      have hmn : m ≤ n := by
        rw [g.length] at hd
        exact zfNat_subset_iff.mp hd
      exact fun a ha ↦ (ZFSet.mem_union.mp ha).elim (fun h ↦ hv' n X h13 h)
        fun h ↦ hm₀ n hmn X' h14 h
    · rcases h15 with ⟨h, -⟩ | ⟨-, rfl⟩
      · exact (hd h).elim
      · exact hv' n _ h13
  · rw [g.length]
    exact zfNat_subset_iff.mpr ((le_max_right _ _).trans hMl)
  · obtain ⟨X, -, h13, h14⟩ := h11 _ (g.seq n)
      (g.mono (hn.le.trans ((le_max_right _ _).trans hMl)))
    exact ⟨X, hv n X h13, h14⟩

end TopologyByExample.Forcing.PartitionPromise
