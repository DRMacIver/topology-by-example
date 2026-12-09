/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.Topology.Separation.Regular

/-!
# The compression lemma of Juhász and Shelah

This file proves the combinatorial core of Juhász and Shelah's theorem that every compact
Hausdorff space has a dense subspace whose density equals its `π`-weight.

For a regular cardinal `κ` and a `κ`-sequence `p` of open sets, and an open set `b`, the
*generator* `genSet p b` is the set of indices `α` such that some finite set `F` of earlier
indices makes `b \ closure (⋃ ξ ∈ F, p ξ)` nonempty and contained in `closure (p α)`. A set of
indices is *small* (`IsSmall κ p`) if it is covered by fewer than `κ` generators. The
*compression lemma* (`exists_weakRefines_of_compressionHyp`) says: if `ℵ₀ ≤ ν` and, for every
regular `κ` with `ν < κ ≤ μ`, the whole index set of every `κ`-sequence of nonempty open sets is
small, then every family of at most `μ` nonempty open sets is weakly refined (each member's
closure contains a member of the refiner) by a family of at most `ν` nonempty open sets. The
proof is by induction on the size of the family; the regular step builds continuous chains of
families and iterates a refinement step `ω` times.

As a consequence (`exists_not_isSmall_of_lt`), in a regular space whose `π`-bases all have more
than `ν` members, some regular `κ > ν` bounded by the size of a `π`-base carries a sequence of
nonempty open sets whose index set is not small.

The argument follows the proof of the lemma in Juhász–Shelah, *`π(X) = δ(X)` for compact `X`*,
Topology Appl. 32 (1989), with nonempty open sets and weak refinement in place of the algebra of
regular open sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4715

open Set Cardinal Order

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- The nonempty open subsets of `X`. -/
def openNonempty (X : Type u) [TopologicalSpace X] : Set (Set X) :=
  {U | IsOpen U ∧ U.Nonempty}

/-- `C` weakly refines `B`: the closure of every member of `B` contains a member of `C`. -/
def WeakRefines (C B : Set (Set X)) : Prop :=
  ∀ b ∈ B, ∃ c ∈ C, c ⊆ closure b

/-- A `π`-base: a family of nonempty open sets such that every nonempty open set contains one. -/
def IsPiBase (P : Set (Set X)) : Prop :=
  (∀ U ∈ P, IsOpen U ∧ U.Nonempty) ∧ ∀ V, IsOpen V → V.Nonempty → ∃ U ∈ P, U ⊆ V

/-- The generator of `b` for the sequence `p`: indices `α` for which a finite set `F` of earlier
indices makes `b \ closure (⋃ ξ ∈ F, p ξ)` nonempty and contained in `closure (p α)`. -/
def genSet {W : Type v} [LinearOrder W] (p : W → Set X) (b : Set X) : Set W :=
  {α | ∃ F : Finset W, (∀ ξ ∈ F, ξ < α) ∧ (b \ closure (⋃ ξ ∈ F, p ξ)).Nonempty ∧
    b \ closure (⋃ ξ ∈ F, p ξ) ⊆ closure (p α)}

/-- A set of indices is `κ`-small for `p` if fewer than `κ` generators of open sets cover it. -/
def IsSmall {W : Type v} [LinearOrder W] (κ : Cardinal.{u}) (p : W → Set X) (T : Set W) :
    Prop :=
  ∃ S : Set (Set X), (∀ s ∈ S, IsOpen s) ∧ #S < κ ∧ T ⊆ ⋃ s ∈ S, genSet p s

/-- The hypothesis of the compression lemma: for every regular `κ` with `ν < κ ≤ μ`, the index
set of every `κ`-sequence of nonempty open sets is small. -/
def CompressionHyp (X : Type u) [TopologicalSpace X] (ν μ : Cardinal.{u}) : Prop :=
  ∀ κ : Cardinal.{u}, κ.IsRegular → ν < κ → κ ≤ μ → ∀ p : κ.ord.ToType → Set X,
    (∀ α, p α ∈ openNonempty X) → IsSmall κ p univ

theorem WeakRefines.trans {A B C : Set (Set X)} (hAB : WeakRefines A B)
    (hBC : WeakRefines B C) : WeakRefines A C := by
  intro c hc
  obtain ⟨b, hb, hbc⟩ := hBC c hc
  obtain ⟨a, ha, hab⟩ := hAB b hb
  exact ⟨a, ha, hab.trans (by simpa using closure_mono hbc)⟩

theorem WeakRefines.refl (B : Set (Set X)) : WeakRefines B B :=
  fun b hb ↦ ⟨b, hb, subset_closure⟩

/-- A family of finite subsets of a small type is small. -/
theorem mk_finset_lt {α : Type v} {κ : Cardinal.{v}} (hκ : ℵ₀ < κ) (h : #α < κ) :
    #(Finset α) < κ := by
  rcases finite_or_infinite α with hα | hα
  · have := Fintype.ofFinite α
    exact (lt_aleph0_of_finite _).trans hκ
  · rwa [mk_finset_of_infinite]

theorem mk_Iic_lt {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (w : κ.ord.ToType) : #(Iic w) < κ := by
  have h : #(Iio w) < κ := by
    simpa using mk_Iio_lt w (by simp)
  rw [← insert_Iio]
  exact mk_insert_le.trans_lt (add_lt_of_lt hκ h (one_lt_aleph0.trans_le hκ))

/-! ### The singular step -/

theorem singular_step {ν κ : Cardinal.{u}} (hν : ℵ₀ ≤ ν) (hνκ : ν < κ) (hsing : ¬ κ.IsRegular)
    (IH : ∀ B ⊆ openNonempty X, #B < κ →
      ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B)
    (B : Set (Set X)) (hB : B ⊆ openNonempty X) (hBκ : #B = κ) :
    ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B := by
  have hκ : ℵ₀ ≤ κ := hν.trans hνκ.le
  have hcof : κ.ord.cof < κ :=
    (Ordinal.cof_ord_le κ).lt_of_ne fun h ↦ hsing ⟨hκ, h.ge⟩
  obtain ⟨e⟩ : Nonempty (κ.ord.ToType ≃ B) := Cardinal.eq.1 (by simp [hBκ])
  obtain ⟨s, hs, hscard⟩ := Order.exists_cof_eq κ.ord.ToType
  rw [Ordinal.cof_toType] at hscard
  let Bw : s → Set (Set X) := fun w ↦ (fun x ↦ (e x : Set X)) '' Iic (w : κ.ord.ToType)
  have hBw : ∀ w, Bw w ⊆ openNonempty X := by
    rintro w _ ⟨x, -, rfl⟩
    exact hB (e x).property
  have hBwκ : ∀ w, #(Bw w) < κ := fun w ↦ mk_image_le.trans_lt (mk_Iic_lt hκ w)
  choose Cw hCwR hCwν hCwB using fun w ↦ IH (Bw w) (hBw w) (hBwκ w)
  let D : Set (Set X) := ⋃ w, Cw w
  have hDR : D ⊆ openNonempty X := iUnion_subset hCwR
  have hDκ : #D < κ := by
    refine (mk_iUnion_le _).trans_lt ?_
    refine (mul_le_mul_right (ciSup_le' hCwν) _).trans_lt ?_
    exact mul_lt_of_lt hκ (hscard ▸ hcof) hνκ
  obtain ⟨C, hCR, hCν, hCD⟩ := IH D hDR hDκ
  refine ⟨C, hCR, hCν, hCD.trans ?_⟩
  intro b hb
  obtain ⟨x, hx⟩ := e.surjective ⟨b, hb⟩
  obtain ⟨w, hw, hxw⟩ := hs x
  obtain ⟨c, hc, hcb⟩ := hCwB ⟨w, hw⟩ b ⟨x, hxw, by simp [hx]⟩
  exact ⟨c, mem_iUnion.2 ⟨_, hc⟩, hcb⟩

/-! ### The regular step -/

/-- A *nice* chain of families of nonempty open sets, indexed by a well-order: increasing,
continuous at limits, and with the `α`-th family of size at most `ν + #(Iio α)`. -/
structure IsNice {W : Type u} [LinearOrder W] (ν : Cardinal.{u}) (F : W → Set (Set X)) :
    Prop where
  subset : ∀ α, F α ⊆ openNonempty X
  mono : Monotone F
  cont : ∀ α, IsSuccLimit α → F α ⊆ ⋃ β ∈ Iio α, F β
  card : ∀ α, #(F α) ≤ ν + #(Iio α)

theorem mul_le_add_aux {ν : Cardinal.{u}} (hν : ℵ₀ ≤ ν) (a : Cardinal.{u}) :
    (a + 1) * ν ≤ ν + a := by
  calc (a + 1) * ν ≤ max (a + 1) ν := mul_le_max_of_aleph0_le_right hν
    _ ≤ ν + (a + 1) := max_le le_add_self le_self_add
    _ = ν + a := by rw [← add_assoc, add_one_of_aleph0_le (hν.trans le_self_add)]

theorem mk_Iic_le_succ {W : Type u} [LinearOrder W] (α : W) : #(Iic α) ≤ #(Iio α) + 1 := by
  rw [← insert_Iio]
  exact mk_insert_le

theorem mk_Iio_succ_le {W : Type u} [LinearOrder W] [SuccOrder W] (α : W) :
    #(Iio (succ α)) ≤ #(Iio α) + 1 :=
  (mk_le_mk_of_subset fun _ h ↦ le_of_lt_succ h).trans (mk_Iic_le_succ α)

/-- The refinement step of the regular case: every nice chain `F` has a nice chain `F'` with
`F' α` weakly refining `F (succ α)` for every `α`. -/
theorem exists_nice_refine {W : Type u} [LinearOrder W] [SuccOrder W] [NoMaxOrder W]
    {ν κ : Cardinal.{u}} (hν : ℵ₀ ≤ ν) (hνκ : ν < κ) (hreg : κ.IsRegular)
    (hW : ∀ α : W, #(Iio α) < κ) [Nonempty X]
    (Himp : ∀ p : W → Set X, (∀ α, p α ∈ openNonempty X) → IsSmall κ p univ)
    (IH : ∀ B ⊆ openNonempty X, #B < κ →
      ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B)
    {F : W → Set (Set X)} (hF : IsNice ν F) :
    ∃ F' : W → Set (Set X), IsNice ν F' ∧ ∀ α, WeakRefines (F' α) (F (succ α)) := by
  classical
  have hκ : ℵ₀ < κ := hν.trans_lt hνκ
  -- columns: `ν.ord.ToType ⊕ W`; at stage `α` the active ones come from `ν.ord.ToType ⊕ Iio α`
  let A : W → Type u := fun α ↦ ν.ord.ToType ⊕ Iio α
  let emb : ∀ α, A α → ν.ord.ToType ⊕ W := fun _ ↦ Sum.map id Subtype.val
  have emb_inj : ∀ α, Function.Injective (emb α) :=
    fun _ ↦ Sum.map_injective.2 ⟨Function.injective_id, Subtype.val_injective⟩
  have hAcard : ∀ α, #(A α) = ν + #(Iio α) := by
    intro α
    simp [A, mk_sum]
  have hA : ∀ α, #(F (succ α)) ≤ #(A α) := by
    intro α
    rw [hAcard]
    refine (hF.card _).trans ?_
    calc ν + #(Iio (succ α)) ≤ ν + (#(Iio α) + 1) := add_le_add le_rfl (mk_Iio_succ_le α)
      _ = ν + #(Iio α) := by
        rw [← add_assoc, add_one_of_aleph0_le (hν.trans le_self_add)]
  let ι : ∀ α, F (succ α) ↪ A α := fun α ↦ Classical.choice ((le_def _ _).1 (hA α))
  let ι' : ∀ α, F (succ α) → ν.ord.ToType ⊕ W := fun α ↦ emb α ∘ ι α
  have ι'_inj : ∀ α, Function.Injective (ι' α) := fun α ↦ (emb_inj α).comp (ι α).injective
  let q : ν.ord.ToType ⊕ W → W → Set X := fun j α ↦
    if h : ∃ d, ι' α d = j then (h.choose : Set X) else univ
  have hq : ∀ j α, q j α ∈ openNonempty X := by
    intro j α
    simp only [q]
    split_ifs with h
    · exact hF.subset _ h.choose.property
    · exact ⟨isOpen_univ, univ_nonempty⟩
  have hq_hit : ∀ α, ∀ d ∈ F (succ α), ∃ a : A α, q (emb α a) α = d := by
    intro α d hd
    refine ⟨ι α ⟨d, hd⟩, ?_⟩
    have h : ∃ d', ι' α d' = emb α (ι α ⟨d, hd⟩) := ⟨⟨d, hd⟩, rfl⟩
    simp only [q, dite_eq_left h]
    rw [ι'_inj α h.choose_spec]
  choose S hSopen hScard hScover using fun j ↦ Himp (q j) (hq j)
  let act : ν.ord.ToType ⊕ W → W → Prop := fun j α ↦ ∃ a : A α, emb α a = j
  let E : W → Set (Set X) := fun α ↦ {c | c.Nonempty ∧ ∃ j, act j α ∧ ∃ s ∈ S j,
    ∃ G : Finset W, (∀ ξ ∈ G, ξ < α) ∧ c = s \ closure (⋃ ξ ∈ G, q j ξ)}
  have hER : ∀ α, E α ⊆ openNonempty X := by
    rintro α c ⟨hc, j, -, s, hs, G, -, rfl⟩
    exact ⟨(hSopen j s hs).sdiff isClosed_closure, hc⟩
  have hErefine : ∀ α, WeakRefines (E α) (F (succ α)) := by
    intro α d hd
    obtain ⟨a, rfl⟩ := hq_hit α d hd
    obtain ⟨s, hs, hαs⟩ := mem_iUnion₂.1 (hScover (emb α a) (mem_univ α))
    obtain ⟨G, hG, hne, hsub⟩ := hαs
    exact ⟨_, ⟨hne, emb α a, ⟨a, rfl⟩, s, hs, G, hG, rfl⟩, hsub⟩
  have hEcont : ∀ α, IsSuccLimit α → ∀ c ∈ E α, ∃ β < α, c ∈ E β := by
    rintro α hα c ⟨hc, j, ⟨a, rfl⟩, s, hs, G, hG, rfl⟩
    -- a stage below `α` where the column is active
    obtain ⟨β₁, hβ₁, a', ha'⟩ : ∃ β₁ < α, ∃ a' : A β₁, emb β₁ a' = emb α a := by
      rcases a with n | ⟨β, hβ⟩
      · obtain ⟨β₁, hβ₁⟩ := not_isMin_iff.1 hα.not_isMin
        exact ⟨β₁, hβ₁, Sum.inl n, rfl⟩
      · exact ⟨succ β, hα.succ_lt hβ, Sum.inr ⟨β, lt_succ_of_not_isMax (hβ.trans_le
          le_rfl).not_isMax⟩, rfl⟩
    -- a stage below `α` above every member of `G`
    obtain ⟨β₂, hβ₂, hGβ₂⟩ : ∃ β₂ < α, ∀ ξ ∈ G, ξ < β₂ := by
      rcases G.eq_empty_or_nonempty with rfl | hGne
      · obtain ⟨β₂, hβ₂⟩ := not_isMin_iff.1 hα.not_isMin
        exact ⟨β₂, hβ₂, by simp⟩
      · refine ⟨succ (G.max' hGne), hα.succ_lt (hG _ (G.max'_mem hGne)), fun ξ hξ ↦ ?_⟩
        exact (G.le_max' ξ hξ).trans_lt
          (lt_succ_of_not_isMax (hG _ (G.max'_mem hGne)).not_isMax)
    refine ⟨max β₁ β₂, max_lt hβ₁ hβ₂, hc, emb α a, ?_, s, hs, G,
      fun ξ hξ ↦ (hGβ₂ ξ hξ).trans_le (le_max_right _ _), rfl⟩
    rcases a' with n | ⟨β, hβ⟩
    · exact ⟨Sum.inl n, ha'⟩
    · exact ⟨Sum.inr ⟨β, hβ.trans_le (le_max_left _ _)⟩, ha'⟩
  have hEcard : ∀ α, #(E α) < κ := by
    intro α
    let f : (Σ a : A α, S (emb α a) × Finset (Iio α)) → Set X := fun x ↦
      (x.2.1 : Set X) \ closure (⋃ ξ ∈ x.2.2, q (emb α x.1) (ξ : W))
    have hsub : E α ⊆ range f := by
      rintro c ⟨-, j, ⟨a, rfl⟩, s, hs, G, hG, rfl⟩
      refine ⟨⟨a, ⟨s, hs⟩, G.subtype (· < α)⟩, ?_⟩
      simp only [f]
      congr 2
      ext x
      simp only [mem_iUnion, Finset.mem_subtype, exists_prop]
      constructor
      · rintro ⟨ξ, hξ, hx⟩
        exact ⟨ξ, hξ, hx⟩
      · rintro ⟨ξ, hξ, hx⟩
        exact ⟨⟨ξ, hG ξ hξ⟩, hξ, hx⟩
    refine (mk_le_mk_of_subset hsub).trans_lt (mk_range_le.trans_lt ?_)
    rw [mk_sigma]
    refine sum_lt_of_isRegular hreg ?_ fun a ↦ ?_
    · rw [hAcard]
      exact add_lt_of_lt hreg.aleph0_le hνκ (hW α)
    · rw [mk_prod, lift_id, lift_id]
      exact mul_lt_of_lt hreg.aleph0_le (hScard _) (mk_finset_lt hκ (hW α))
  choose C hCR hCν hCE using fun α ↦ IH (E α) (hER α) (hEcard α)
  let F' : W → Set (Set X) := fun α ↦
    if IsSuccLimit α then ⋃ β ∈ Iio α, C β else ⋃ β ∈ Iic α, C β
  have hF'le : ∀ α, F' α ⊆ ⋃ β ∈ Iic α, C β := by
    intro α
    simp only [F']
    split_ifs
    · exact biUnion_subset_biUnion_left Iio_subset_Iic_self
    · exact le_rfl
  have hCF' : ∀ α, C α ⊆ F' (succ α) := by
    intro α
    simp only [F', ite_eq_right (not_isSuccLimit_succ α)]
    exact subset_biUnion_of_mem (u := C) (show α ∈ Iic (succ α) from le_succ α)
  have hF'ge : ∀ α β, α < β → ⋃ γ ∈ Iic α, C γ ⊆ F' β := by
    intro α β hαβ
    simp only [F']
    split_ifs
    · exact biUnion_subset_biUnion_left fun γ hγ ↦ lt_of_le_of_lt hγ hαβ
    · exact biUnion_subset_biUnion_left fun γ hγ ↦ le_trans hγ hαβ.le
  refine ⟨F', ⟨fun α ↦ ?_, fun α β hαβ ↦ ?_, fun α hα ↦ ?_, fun α ↦ ?_⟩, fun α ↦ ?_⟩
  · exact (hF'le α).trans (iUnion₂_subset fun β _ ↦ hCR β)
  · rcases hαβ.eq_or_lt with rfl | hlt
    · exact le_rfl
    · exact (hF'le α).trans (hF'ge α β hlt)
  · simp only [F', ite_eq_left hα]
    refine iUnion₂_subset fun β hβ ↦ (hCF' β).trans ?_
    exact subset_biUnion_of_mem (u := F') (hα.succ_lt hβ)
  · have hC : ∀ s : Set W, #(⋃ β ∈ s, C β) ≤ #s * ν := fun s ↦
      (mk_biUnion_le _ _).trans (mul_le_mul' le_rfl (ciSup_le' fun β ↦ hCν β))
    simp only [F']
    split_ifs
    · exact (hC _).trans ((mul_le_mul' le_self_add le_rfl).trans (mul_le_add_aux hν _))
    · exact (hC _).trans ((mul_le_mul' (mk_Iic_le_succ α) le_rfl).trans (mul_le_add_aux hν _))
  · by_cases hα : IsSuccLimit α
    · intro d hd
      obtain ⟨c, hc, hcd⟩ := hErefine α d hd
      obtain ⟨β, hβ, hcβ⟩ := hEcont α hα c hc
      obtain ⟨c', hc', hc'c⟩ := hCE β c hcβ
      refine ⟨c', ?_, hc'c.trans (by simpa using closure_mono hcd)⟩
      simp only [F', ite_eq_left hα]
      exact mem_biUnion hβ hc'
    · refine WeakRefines.trans (fun e he ↦ ?_) (hErefine α)
      obtain ⟨c, hc, hce⟩ := hCE α e he
      refine ⟨c, ?_, hce⟩
      simp only [F', ite_eq_right hα]
      exact mem_biUnion le_rfl hc

/-- The regular step of the compression lemma: a family of `κ` nonempty open sets, `κ` regular,
is weakly refined by `ν` of them, given the hypothesis at `κ` and the result below `κ`. -/
theorem regular_step {ν κ : Cardinal.{u}} (hν : ℵ₀ ≤ ν) (hνκ : ν < κ) (hreg : κ.IsRegular)
    (Himp : ∀ p : κ.ord.ToType → Set X, (∀ α, p α ∈ openNonempty X) → IsSmall κ p univ)
    (IH : ∀ B ⊆ openNonempty X, #B < κ →
      ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B)
    (B : Set (Set X)) (hB : B ⊆ openNonempty X) (hBκ : #B = κ) :
    ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B := by
  classical
  have hκ0 : ℵ₀ ≤ κ := hreg.aleph0_le
  have : NoMaxOrder κ.ord.ToType := noMaxOrder hκ0
  obtain ⟨e⟩ : Nonempty (κ.ord.ToType ≃ B) := Cardinal.eq.1 (by simp [hBκ])
  have : Nonempty κ.ord.ToType := nonempty_ord_toType hreg.pos.ne'
  have : Nonempty X := ⟨(hB (e (Classical.arbitrary _)).property).2.some⟩
  have hW : ∀ α : κ.ord.ToType, #(Iio α) < κ := fun α ↦ by simpa using mk_Iio_lt α (by simp)
  let F0 : κ.ord.ToType → Set (Set X) := fun α ↦ (fun β ↦ (e β : Set X)) '' Iio α
  have hF0 : IsNice ν F0 := by
    refine ⟨?_, fun α α' h ↦ image_mono (Iio_subset_Iio h), ?_, fun α ↦ ?_⟩
    · rintro α _ ⟨β, -, rfl⟩
      exact hB (e β).property
    · rintro α hα _ ⟨β, hβ, rfl⟩
      exact mem_iUnion₂.2 ⟨succ β, hα.succ_lt hβ, ⟨β, lt_succ β, rfl⟩⟩
    · exact mk_image_le.trans le_add_self
  have step : ∀ F : {F : κ.ord.ToType → Set (Set X) // IsNice ν F},
      ∃ F' : {F : κ.ord.ToType → Set (Set X) // IsNice ν F},
        ∀ α, WeakRefines (F'.val α) (F.val (succ α)) := fun F ↦
    let ⟨F', h1, h2⟩ := exists_nice_refine hν hνκ hreg hW Himp IH F.property
    ⟨⟨F', h1⟩, h2⟩
  choose next hnext using step
  let seq : ℕ → {F : κ.ord.ToType → Set (Set X) // IsNice ν F} := fun n ↦ next^[n] ⟨F0, hF0⟩
  have hseq : ∀ n, next (seq n) = seq (n + 1) := fun n ↦
    (Function.iterate_succ_apply' next n _).symm
  let C : Set (Set X) := ⋃ n, ⋃ α ∈ {α : κ.ord.ToType | IsMin α}, (seq n).val α
  have key : ∀ α n, ∀ b ∈ (seq n).val α, ∃ c ∈ C, c ⊆ closure b := by
    intro α
    induction α using WellFoundedLT.induction with
    | _ α IHα =>
      intro n b hb
      by_cases hmin : IsMin α
      · exact ⟨b, mem_iUnion.2 ⟨n, mem_biUnion hmin hb⟩, subset_closure⟩
      by_cases hlim : IsSuccLimit α
      · obtain ⟨β, hβ, hbβ⟩ := mem_iUnion₂.1 ((seq n).property.cont α hlim hb)
        exact IHα β hβ n b hbβ
      · obtain ⟨β, hβα⟩ :=
          not_isSuccPrelimit_iff.1 ((not_isSuccLimit_iff.1 hlim).resolve_left hmin)
        obtain ⟨b', hb', hb'b⟩ := hnext (seq n) β b (hβα.succ_eq ▸ hb)
        obtain ⟨c, hc, hcb'⟩ := IHα β hβα.lt (n + 1) b' (hseq n ▸ hb')
        exact ⟨c, hc, hcb'.trans (by simpa using closure_mono hb'b)⟩
  refine ⟨C, ?_, ?_, ?_⟩
  · exact iUnion_subset fun n ↦ iUnion₂_subset fun α _ ↦ (seq n).property.subset α
  · have hn : ∀ n, #(⋃ α ∈ {α : κ.ord.ToType | IsMin α}, (seq n).val α) ≤ ν := by
      intro n
      refine (mk_biUnion_le _ _).trans ?_
      have h1 : #{α : κ.ord.ToType | IsMin α} ≤ 1 :=
        mk_le_one_iff_set_subsingleton.2 fun a ha b hb ↦
          (le_total a b).elim (fun h ↦ le_antisymm h (hb h)) fun h ↦ le_antisymm (ha h) h
      have h2 : (⨆ α : {α : κ.ord.ToType | IsMin α}, #((seq n).val α.val)) ≤ ν := by
        refine ciSup_le' fun α ↦ ((seq n).property.card α).trans ?_
        simp [α.property.Iio_eq]
      calc _ ≤ 1 * ν := mul_le_mul' h1 h2
        _ = ν := one_mul ν
    have := mk_iUnion_le_lift (fun n : ℕ ↦ ⋃ α ∈ {α : κ.ord.ToType | IsMin α}, (seq n).val α)
    simp only [lift_uzero, mk_nat, lift_aleph0] at this
    exact this.trans ((mul_le_mul' le_rfl (ciSup_le' hn)).trans
      (mul_le_max_of_aleph0_le_right hν |>.trans (max_le hν le_rfl)))
  · intro b hb
    obtain ⟨β, hβ⟩ := e.surjective ⟨b, hb⟩
    exact key (succ β) 0 b ⟨β, lt_succ β, by simp [hβ]⟩

/-! ### The compression lemma -/

/-- **Compression lemma** (Juhász–Shelah). If `ℵ₀ ≤ ν` and, for every regular `κ` with
`ν < κ ≤ μ`, the index set of every `κ`-sequence of nonempty open sets is small, then every
family of at most `μ` nonempty open sets is weakly refined by at most `ν` nonempty open sets. -/
theorem exists_weakRefines_of_compressionHyp {ν μ : Cardinal.{u}} (hν : ℵ₀ ≤ ν)
    (H : CompressionHyp X ν μ) (B : Set (Set X)) (hB : B ⊆ openNonempty X) (hBμ : #B ≤ μ) :
    ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B := by
  suffices h : ∀ κ : Cardinal.{u}, κ ≤ μ → ∀ B ⊆ openNonempty X, #B = κ →
      ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B from h _ hBμ B hB rfl
  intro κ
  induction κ using WellFoundedLT.induction with
  | _ κ IHκ =>
    intro hκμ B hB hBκ
    have IH : ∀ B ⊆ openNonempty X, #B < κ →
        ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B := fun B' hB' hB'κ ↦
      IHκ _ hB'κ (hB'κ.le.trans hκμ) B' hB' rfl
    rcases le_or_gt κ ν with hκν | hνκ
    · exact ⟨B, hB, hBκ ▸ hκν, WeakRefines.refl B⟩
    by_cases hreg : κ.IsRegular
    · exact regular_step hν hνκ hreg (H κ hreg hνκ hκμ) IH B hB hBκ
    · exact singular_step hν hνκ hreg IH B hB hBκ

/-- In a regular space, a weak refiner of a `π`-base by nonempty open sets is a `π`-base. -/
theorem IsPiBase.of_weakRefines [RegularSpace X] {P C : Set (Set X)} (hP : IsPiBase P)
    (hC : C ⊆ openNonempty X) (hCP : WeakRefines C P) : IsPiBase C := by
  refine ⟨hC, fun V hV ⟨x, hx⟩ ↦ ?_⟩
  obtain ⟨t, ht, htc, htV⟩ := exists_mem_nhds_isClosed_subset (hV.mem_nhds hx)
  obtain ⟨U, hU, hUt⟩ := hP.2 (interior t) isOpen_interior ⟨x, mem_interior_iff_mem_nhds.2 ht⟩
  obtain ⟨c, hc, hcU⟩ := hCP U hU
  refine ⟨c, hc, hcU.trans ((closure_mono hUt).trans ?_)⟩
  exact (closure_minimal interior_subset htc).trans htV

/-- In a regular space all of whose `π`-bases have more than `ν ≥ ℵ₀` members, some regular
`κ > ν`, at most the size of a given `π`-base `P`, carries a sequence of nonempty open sets whose
index set is not small. -/
theorem exists_not_isSmall_of_lt [RegularSpace X] {ν : Cardinal.{u}} (hν : ℵ₀ ≤ ν)
    {P : Set (Set X)} (hP : IsPiBase P) (hmin : ∀ Q : Set (Set X), IsPiBase Q → ν < #Q) :
    ∃ κ : Cardinal.{u}, κ.IsRegular ∧ ν < κ ∧ κ ≤ #P ∧ ∃ p : κ.ord.ToType → Set X,
      (∀ α, p α ∈ openNonempty X) ∧ ¬ IsSmall κ p univ := by
  by_contra h
  push Not at h
  have H : CompressionHyp X ν #P := fun κ hκ hνκ hκP p hp ↦ h κ hκ hνκ hκP p hp
  obtain ⟨C, hCR, hCν, hCP⟩ := exists_weakRefines_of_compressionHyp hν H P hP.1 le_rfl
  exact (hmin C (hP.of_weakRefines hCR hCP)).not_ge hCν

end TopologyByExample.OpenProblems.Solutions.TbeOp4715
