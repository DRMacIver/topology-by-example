/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.MergingFamilies.Pointed
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.FarRelationRows.Setting
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Miller.ReflectBound
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The merging family of a pointed family

Let `(T, A)` be a pointed family in a transitive model of the continuum hypothesis. We construct a
decreasing sequence of length `ω₁` of sequences of points with large closures which decides all
sets of finite sets and which goes into each closed set in `A`. The sets of finite sets which are
near some member of the sequence form a merging family. Each member of this family can be
restricted to each neighbourhood of a closed set in `A`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MergeTree

open TransitiveModel FilterMiller

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T A : ZFSet.{u}}

/-- The sequence given by `y` lies below those given by the values of `r` and below `Z`, it has a
large closure, and it decides the set with the number `α` in the list `e`. -/
private def StepR (T A e P : ZFSet.{u}) (Z : Set ((ℕ × ℕ) × ℕ)) (α r y : ZFSet.{u}) : Prop :=
  Pts T (rd _ y) ∧ Large T A (Cl (rd _ y)) ∧ (∀ j, Cl Z (pt (rd _ y) j)) ∧
    (∀ β ∈ α, ∀ u ∈ P, ZFSet.pair β u ∈ r → ∀ j, Cl (rd _ u) (pt (rd _ y) j)) ∧
      ∀ x ∈ P, ZFSet.pair α x ∈ e → (st (rd (ℕ × ℕ) x) ∈ A → ∀ j, Out (rd _ x) (pt (rd _ y) j)) ∧
        (NearAll (rd _ y) (rd _ x) ∨ ¬ Large T A fun z ↦ Cl (rd _ y) z ∧ Adh (rd _ x) z)

omit [TransitiveModel N] in
private theorem apply_pair {X Y f a : ZFSet.{u}} (hf : ZFSet.IsFunc X Y f) (ha : a ∈ X) :
    ZFSet.pair a (apply f a) ∈ f :=
  pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ ha)

private theorem definable_nearAll {Z : (ℕ → ZFSet.{u}) → Set ((ℕ × ℕ) × ℕ)}
    {C : (ℕ → ZFSet.{u}) → Set (Finset ℕ)} (hZ : STerm N Z) (hC : STerm N C) :
    DefinablePred N (fun ρ ↦ NearAll (Z ρ) (C ρ)) :=
  all_coded (P := fun j ρ ↦ Adh (C ρ) (pt (Z ρ) j))
    (hC.shift.adh (hZ.shift.pt (.ofDef (.var 0))))

private theorem definable_below {Z W : (ℕ → ZFSet.{u}) → Set ((ℕ × ℕ) × ℕ)}
    (hZ : STerm N Z) (hW : STerm N W) : DefinablePred N (fun ρ ↦ ∀ j, Cl (Z ρ) (pt (W ρ) j)) :=
  all_coded (P := fun j ρ ↦ Cl (Z ρ) (pt (W ρ) j)) (hZ.shift.cl (hW.shift.pt (.ofDef (.var 0))))

private theorem definable_stepR {e P : ZFSet.{u}} (hT : T ∈ N) (hA : A ∈ N) (he : e ∈ N)
    (hP : P ∈ N) {Z : Set ((ℕ × ℕ) × ℕ)} (hZ : Real N Z) : Definable3 N (StepR T A e P Z) := by
  have v {α : Type} [Coded α] (i : ℕ) : STerm N (fun ρ : ℕ → ZFSet.{u} ↦ rd α (ρ i)) :=
    .ofDef (.var i)
  have h1 : Definable1 N fun y ↦ Pts T (rd _ y) := STerm.pts hT (v 0)
  have h2 : Definable1 N fun y ↦ Large T A (Cl (rd _ y)) :=
    definable_large hT hA (P := fun z ρ ↦ Cl (rd _ (ρ 0)) z) ((v 1).cl (v 0))
  have h3 : Definable1 N fun y ↦ ∀ j, Cl Z (pt (rd _ y) j) := definable_below (.const hZ) (v 0)
  have h4 : Definable2 N fun u y ↦ ∀ j, Cl (rd _ u) (pt (rd _ y) j) := definable_below (v 0) (v 1)
  have h5 : Definable2 N fun x y ↦ st (rd (ℕ × ℕ) x) ∈ A → ∀ j, Out (rd _ x) (pt (rd _ y) j) :=
    ((v 0).memFam hA).imp (all_coded (P := fun j ρ ↦ Out (rd _ (ρ 0)) (pt (rd _ (ρ 1)) j))
      ((v 1).out ((v 2).pt (.ofDef (.var 0)))))
  have h6 : Definable2 N fun x y ↦ NearAll (rd _ y) (rd _ x) ∨
      ¬ Large T A fun z ↦ Cl (rd _ y) z ∧ Adh (rd _ x) z :=
    (definable_nearAll (v 1) (v 0)).or (definable_large hT hA
      (P := fun z ρ ↦ Cl (rd _ (ρ 1)) z ∧ Adh (rd _ (ρ 0)) z)
        (.and ((v 2).cl (v 0)) ((v 1).adh (v 0)))).not
  unfold StepR
  zfdef [h1, h2, h3, h4, h5, h6]

/-- A decreasing sequence of sequences of points of length `ω₁`. -/
private structure IsTower (N : Set ZFSet.{u}) [TransitiveModel N] (T A f : ZFSet.{u}) : Prop where
  mem : f ∈ N
  pts : ∀ α ∈ aleph1In N, Pts T (rd _ (apply f α))
  below : ∀ α ∈ aleph1In N, ∀ β ∈ α, ∀ j, Cl (rd _ (apply f β)) (pt (rd _ (apply f α)) j)
  out : ∀ a : Set (ℕ × ℕ), st a ∈ A → ∃ α ∈ aleph1In N, ∀ j, Out a (pt (rd _ (apply f α)) j)
  decides : ∀ C : Set (Finset ℕ), Real N C → ∃ α ∈ aleph1In N, NearAll (rd _ (apply f α)) C ∨
    ¬ Large T A fun z ↦ Cl (rd _ (apply f α)) z ∧ Adh C z

/-- **The construction of the sequence.** -/
private theorem IsPointed.exists_tower (h : IsPointed N T A) (hCH : CHIn N) :
    ∃ f, IsTower N T A f := by
  have hω := omega_mem (M := N)
  have h1 := aleph1In_mem (M := N)
  have ho := isOrdinal_aleph1In (M := N)
  have hP := powersetIn_mem hω
  have hT := h.points_mem
  have hA := h.sets_mem
  obtain ⟨Z, hZ, hZT, hZl⟩ := h.start
  have hreal {α : Type} [Coded α] {S : Set α} (hS : Real N S) : st S ∈ powersetIn N ZFSet.omega :=
    (mem_powersetIn hω).mpr ⟨hS, st_subset S⟩
  have hreal' {α : Type} [Coded α] {x : ZFSet.{u}} (hx : x ∈ powersetIn N ZFSet.omega) :
      Real N (rd α x) := real_rd (trans hP hx)
  obtain ⟨e, he, hef, hes⟩ := chIn_iff_hasSurjectionIn.mp hCH
  have hen := isFunction_of_isFunc hef
  obtain ⟨f, hf, hstep⟩ := exists_ord_seq_of_step h1 ho hP (hreal hZ)
    (definable_stepR hT hA he hP hZ) fun α hα r hr hrf hrs ↦ by
      -- the earlier sequences, listed in type `ω`
      have hrn := isFunction_of_isFunc hrf
      let S (β : ZFSet.{u}) : Set ((ℕ × ℕ) × ℕ) := rd _ (apply r β)
      have hαo := ho.mem hα
      have hSs {β : ZFSet.{u}} (hβ : β ∈ α) := hrs β hβ
      let I (Y : Set ((ℕ × ℕ) × ℕ)) : Prop := Y = Z ∨ ∃ β ∈ α, Y = S β
      have hIT {Y} (hY : I Y) : Pts T Y ∧ Large T A (Cl Y) := by
        rcases hY with rfl | ⟨β, hβ, rfl⟩
        exacts [⟨hZT, hZl⟩, ⟨(hSs hβ).1, (hSs hβ).2.1⟩]
      have hIle {Y Y'} (hY : I Y) (hY' : I Y') : (∀ j, Cl Y (pt Y' j)) ∨ ∀ j, Cl Y' (pt Y j) := by
        rcases hY with rfl | ⟨β, hβ, rfl⟩ <;> rcases hY' with rfl | ⟨γ, hγ, rfl⟩
        · exact .inl fun j ↦ cl_pt j
        · exact .inl (hSs hγ).2.2.1
        · exact .inr (hSs hβ).2.2.1
        · have key {β γ} (hβ : β ∈ α) (hγ : γ ∈ α) (hl : β ∈ γ) (j) : Cl (S β) (pt (S γ) j) := by
            refine (hSs hγ).2.2.2.1 β hl _ (apply_mem_codomain hrf hβ)
              (pair_mem_restrict.mpr ⟨apply_pair hrf hβ, hl⟩) j
          rcases (hαo.mem hβ).mem_trichotomous (hαo.mem hγ) with hl | rfl | hl
          exacts [.inl (key hβ hγ hl), .inl fun j ↦ cl_pt j, .inr (key hγ hβ hl)]
      obtain ⟨Y, hY, hYI, hYa⟩ : ∃ Y : Set (ℕ × ((ℕ × ℕ) × ℕ)), Real N Y ∧
          (∀ k, I {z | (k, z) ∈ Y}) ∧ ∀ β ∈ α, ∃ k, {z | (k, z) ∈ Y} = S β := by
        rcases (isCountableIn_iff_empty_or_surj (TransitiveModel.trans h1 hα)).mp
          (isCountableIn_of_mem_aleph1In hα) with rfl | ⟨g, hg, hgf, hgs⟩
        · exact ⟨_, real_all hZ, fun _ ↦ .inl rfl, fun β hβ ↦ (ZFSet.notMem_empty _ hβ).elim⟩
        · have h1' := h1
          have hd : DefinablePred N (fun ρ ↦ ∃ i ∈ ZFSet.omega, ∃ β ∈ α,
              ∃ u ∈ powersetIn N ZFSet.omega, de ℕ i = (de (ℕ × ((ℕ × ℕ) × ℕ)) (ρ 0)).1 ∧
                ZFSet.pair i β ∈ g ∧ ZFSet.pair β u ∈ r ∧
                  (de (ℕ × ((ℕ × ℕ) × ℕ)) (ρ 0)).2 ∈ rd _ u) := by
            have h1 : Definable2 N (fun i x : ZFSet.{u} ↦
                de ℕ i = (de (ℕ × ((ℕ × ℕ) × ℕ)) x).1) :=
              (Term.ofDef (.var 0)).eq (.fst (.ofDef (.var 1)))
            have h2 : Definable2 N (fun u x : ZFSet.{u} ↦
                (de (ℕ × ((ℕ × ℕ) × ℕ)) x).2 ∈ rd _ u) :=
              Term.mem (.snd (.ofDef (.var 1))) (.ofDef (.var 0))
            have := TransitiveModel.trans h1' hα
            zfdef [h1, h2]
          let Y : Set (ℕ × ((ℕ × ℕ) × ℕ)) := {x | ∃ i ∈ ZFSet.omega, ∃ β ∈ α,
            ∃ u ∈ powersetIn N ZFSet.omega, de ℕ i = x.1 ∧ ZFSet.pair i β ∈ g ∧
              ZFSet.pair β u ∈ r ∧ x.2 ∈ rd _ u}
          have hYs (k : ℕ) : {z | (k, z) ∈ Y} = S (apply g (en k)) := by
            have hgn := isFunction_of_isFunc hgf
            have hk := en_mem_omega (α := ℕ) k
            ext z
            constructor
            · rintro ⟨i, hi, β, hβ, u, hu, hik, h1, h2, h3⟩
              obtain rfl : i = en k := (en_de (α := ℕ) hi).symm.trans (congrArg en hik)
              change z ∈ rd _ (apply r (apply g (en k)))
              rwa [apply_eq_of_mem hgn h1, apply_eq_of_mem hrn h2]
            · intro hz
              have hβ := apply_mem_codomain hgf hk
              exact ⟨_, hk, _, hβ, _, apply_mem_codomain hrf hβ, de_en k, apply_pair hgf hk,
                apply_pair hrf hβ, hz⟩
          refine ⟨Y, STerm.real (T := Y) hd, fun k ↦ .inr ⟨_, apply_mem_codomain hgf
            (en_mem_omega k), hYs k⟩, fun β hβ ↦ ?_⟩
          obtain ⟨i, hi, hiβ⟩ := hgs β hβ
          refine ⟨de ℕ i, (hYs _).trans ?_⟩
          rw [en_de hi, apply_eq_of_mem (isFunction_of_isFunc hgf) hiβ]
      obtain ⟨W, hW, hWT, hWl, hWY, hWa, hWC⟩ := h.exists_below hY (fun k ↦ (hIT (hYI k)).1)
        (fun n ↦ by
          obtain ⟨Y', hY', hYn⟩ : ∃ Y', I Y' ∧ ∀ k < n, ∀ j, Cl {z | (k, z) ∈ Y} (pt Y' j) := by
            induction n with
            | zero => exact ⟨Z, .inl rfl, fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
            | succ n ih =>
              obtain ⟨Y', hY', h⟩ := ih
              rcases hIle hY' (hYI n) with hl | hl
              · refine ⟨_, hYI n, fun k hk ↦ ?_⟩
                rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hk | rfl
                exacts [fun j ↦ (hl j).trans (h k hk), fun j ↦ cl_pt j]
              · refine ⟨_, hY', fun k hk ↦ ?_⟩
                rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hk | rfl
                exacts [h k hk, hl]
          exact (hIT hY').2.mono fun y hy k hk ↦ hy.trans (hYn k hk))
        (hreal' (α := Finset ℕ) (apply_mem_codomain hef hα)) (rd _ (apply e α))
      refine ⟨_, hreal hW, ?_⟩
      unfold StepR
      rw [rd_st]
      refine ⟨hWT, hWl, fun j ↦ ?_, fun β hβ u _ hu j ↦ ?_, fun x _ hx ↦ ?_⟩
      · have := hWY j 0
        rcases hYI 0 with h | ⟨β, hβ, h⟩
        · exact h ▸ this
        · exact (h ▸ this).trans (hSs hβ).2.2.1
      · obtain ⟨k, hk⟩ := hYa β hβ
        rw [← apply_eq_of_mem hrn hu]
        change Cl (S β) _
        exact hk ▸ hWY j k
      · rw [← apply_eq_of_mem hen hx]
        exact ⟨hWa, hWC⟩
  obtain ⟨hfN, hff⟩ := (TransitiveModel.mem_funsIn h1 hP).mp hf
  refine ⟨f, hfN, fun α hα ↦ (hstep α hα).1, fun α hα β hβ ↦ ?_, fun a ha ↦ ?_, fun C hC ↦ ?_⟩
  · have hβ1 := ho.isTransitive _ hα hβ
    exact (hstep α hα).2.2.2.1 β hβ _ (apply_mem_codomain hff hβ1)
      (pair_mem_restrict.mpr ⟨apply_pair hff hβ1, hβ⟩)
  · obtain ⟨α, hα, hαa⟩ := hes _ (hreal (TransitiveModel.trans hA ha : Real N a))
    have := ((hstep α hα).2.2.2.2 _ (hreal (TransitiveModel.trans hA ha : Real N a)) hαa).1
    rw [rd_st] at this
    exact ⟨α, hα, this ha⟩
  · obtain ⟨α, hα, hαa⟩ := hes _ (hreal hC)
    have := ((hstep α hα).2.2.2.2 _ (hreal hC) hαa).2
    rw [rd_st] at this
    exact ⟨α, hα, this⟩

/-- **The family.** In a model of the continuum hypothesis a pointed family gives a family of sets
of finite sets which is given by points, and whose members can be restricted to all neighbourhoods
of the closed sets. -/
theorem IsPointed.exists_hasPoints (h : IsPointed N T A) (hCH : CHIn N) :
    ∃ H, HasPoints N H ∧ ∀ a : Set (ℕ × ℕ), st a ∈ A → ∀ n, ∀ C : Set (Finset ℕ), st C ∈ H →
      st {u ∈ C | ∀ c ∈ u, (n, c) ∈ a} ∈ H := by
  obtain ⟨f, hf⟩ := h.exists_tower hCH
  have hT := h.points_mem
  have hA := h.sets_mem
  have hω := omega_mem (M := N)
  have h1 := aleph1In_mem (M := N)
  have ho := isOrdinal_aleph1In (M := N)
  have hP := powersetIn_mem hω
  have hfN := hf.mem
  let W (α : ZFSet.{u}) : Set ((ℕ × ℕ) × ℕ) := rd _ (apply f α)
  have hWs {α} (hα : α ∈ aleph1In N) : IsPointSeq (W α) := h.isPointSeq (hf.pts α hα)
  have hle {α β} (hα : α ∈ aleph1In N) (hβ : β ∈ α ∨ β = α) (j) : Cl (W β) (pt (W α) j) := by
    rcases hβ with hβ | rfl
    exacts [hf.below α hα β hβ j, cl_pt j]
  have hout {a : Set (ℕ × ℕ)} (ha : st a ∈ A) {α β} (hα : α ∈ aleph1In N)
      (h' : ∀ j, Out a (pt (W α) j)) (hβ : β ∈ aleph1In N) (hl : α ∈ β ∨ α = β) (j) :
      Out a (pt (W β) j) :=
    h.closed a ha _ (real_rd (apply_mem hfN (TransitiveModel.trans h1 hα))) (hf.pts α hα) h' _
      (hf.pts β hβ j) (hle hβ hl j)
  have hmax {α β} (hα : α ∈ aleph1In N) (hβ : β ∈ aleph1In N) : ∃ γ ∈ aleph1In N,
      (α ∈ γ ∨ α = γ) ∧ (β ∈ γ ∨ β = γ) := by
    rcases (ho.mem hα).mem_trichotomous (ho.mem hβ) with hl | rfl | hl
    exacts [⟨β, hβ, .inl hl, .inr rfl⟩, ⟨α, hα, .inr rfl, .inr rfl⟩, ⟨α, hα, .inr rfl, .inl hl⟩]
  have hWt (i : ℕ) : STerm N (fun ρ ↦ W (ρ i)) :=
    .ofDef (.app1 (FarRelationRows.definable_apply hfN) (fun x hx ↦ apply_mem hfN hx) (.var i))
  have hd' : Definable2 N fun x α ↦ NearAll (W α) (rd _ x) :=
    definable_nearAll (hWt 1) (.ofDef (.var 0))
  let H := ZFSet.sep (fun x ↦ ∃ α ∈ aleph1In N, NearAll (W α) (rd _ x)) (powersetIn N ZFSet.omega)
  have hH {C : Set (Finset ℕ)} (hC : Real N C) :
      st C ∈ H ↔ ∃ α ∈ aleph1In N, NearAll (W α) C := by
    rw [ZFSet.mem_sep, mem_powersetIn hω, rd_st]
    exact and_iff_right ⟨hC, st_subset C⟩
  have hHN : H ∈ N := sep_mem_of_definable (by zfdef [hd']) hP
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  refine ⟨H, ⟨hHN, ?_, fun B C hB hC hBC ↦ ?_, fun R hR hRH ↦ ?_⟩, fun a ha n C hC ↦ ?_⟩
  · have hU : Real N {u : Finset ℕ | u.Nonempty} :=
      STerm.real (T := {u : Finset ℕ | u.Nonempty}) (Term.finNonempty (.ofDef (.var 0)))
    refine (hH hU).mpr ⟨∅, h0, fun j i ↦ ?_⟩
    obtain ⟨c, hc⟩ := h.row _ (hf.pts ∅ h0 j) i
    exact ⟨{c}, ⟨c, by simp⟩, ⟨c, by simp⟩, by simpa [W, pt] using hc⟩
  · obtain ⟨α, hα, hn⟩ := (hH (TransitiveModel.trans hHN hBC)).mp hBC
    by_contra! hno
    simp only [hH hB, hH hC, not_exists, not_and] at hno
    have key {D : Set (Finset ℕ)} (hD : Real N D) (hno : ∀ α ∈ aleph1In N, ¬ NearAll (W α) D) :
        ∃ β ∈ aleph1In N, ∃ b : Set (ℕ × ℕ), st b ∈ A ∧ ∀ y : Set (ℕ × ℕ), st y ∈ T →
          Cl (W β) y → Adh D y → ¬ Out b y := by
      obtain ⟨β, hβ, h'⟩ := hf.decides D hD
      have h' := h'.resolve_left (hno β hβ)
      simp only [Large, not_forall, not_exists, not_and] at h'
      obtain ⟨b, hb, h'⟩ := h'
      exact ⟨β, hβ, b, hb, fun y hy h1 h2 ↦ h' y hy ⟨h1, h2⟩⟩
    obtain ⟨β, hβ, b, hb, hbB⟩ := key hB hno.1
    obtain ⟨γ, hγ, c, hc, hcC⟩ := key hC hno.2
    obtain ⟨d, hd, hdd⟩ := h.directed b c hb hc
    obtain ⟨δ, hδ, hδd⟩ := hf.out d hd
    obtain ⟨ε, hε, h1, h2⟩ := hmax hα hβ
    obtain ⟨ζ, hζ, h3, h4⟩ := hmax hγ hδ
    obtain ⟨η, hη, h5, h6⟩ := hmax hε hζ
    have htr {β γ δ : ZFSet.{u}} (hδ : δ ∈ aleph1In N) (h : β ∈ γ ∨ β = γ) (h' : γ ∈ δ ∨ γ = δ) :
        β ∈ δ ∨ β = δ := by
      rcases h' with h' | rfl
      · rcases h with h | rfl
        exacts [.inl ((ho.mem hδ).isTransitive _ h' h), .inl h']
      · exact h
    have hy : st (pt (W η) 0) ∈ T := hf.pts η hη 0
    have hdy := hout hd hδ hδd hη (htr hη h4 h6) 0
    have hc := hdd _ hy hdy
    rcases Adh.or (h.anti _ hy) (hn.of_cl (hle hη (htr hη h1 h5)) 0) with h' | h'
    · exact hbB _ hy (hle hη (htr hη h2 h5) 0) h' hc.1
    · exact hcC _ hy (hle hη (htr hη h3 h6) 0) h' hc.2
  · obtain ⟨β, hβ, hb⟩ := MillerReflect.regular_bound h1 isRegularCardinalIn_aleph1In
      omega_mem_aleph1In hω (hasInjectionIn_refl hω)
      (P := fun k α ↦ NearAll (W α) {u | (de ℕ k, u) ∈ R})
      (definable_nearAll (hWt 1) (.setOf (Term.mem (.prodMk (.ofDef (.var 1)) (.ofDef (.var 0)))
        (.const hR)))) fun k _ ↦ (hH (TransitiveModel.trans hHN (hRH (de ℕ k)))).mp (hRH (de ℕ k))
    refine ⟨W β, real_rd (apply_mem hfN (TransitiveModel.trans h1 hβ)), hWs hβ, fun k ↦ ?_,
      fun C hC hn ↦ (hH hC).mpr ⟨β, hβ, hn⟩⟩
    obtain ⟨γ, hγ, h'⟩ := hb _ (en_mem_omega k)
    rw [de_en] at h'
    exact h'.of_cl (hle hβ (.inl hγ))
  · have hCr : Real N C := TransitiveModel.trans hHN hC
    have har : Real N a := TransitiveModel.trans hA ha
    obtain ⟨α, hα, hn⟩ := (hH hCr).mp hC
    obtain ⟨β, hβ, hb⟩ := hf.out a ha
    obtain ⟨γ, hγ, h2, h3⟩ := hmax hα hβ
    have hr : Real N {u ∈ C | ∀ c ∈ u, (n, c) ∈ a} := by
      have h1 := STerm.const (N := N) hCr
      have h2 := STerm.const (N := N) har
      exact STerm.real (by rdef [h1, h2])
    exact (hH hr).mpr ⟨γ, hγ, (hn.of_cl (hle hγ h2)).restrict (hWs hγ) (hout ha hβ hb hγ h3) n⟩

end TopologyByExample.Forcing.MergeTree
