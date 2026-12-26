/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.OpenProblems.Resolved.ClosedSeparablePFA
import TopologyByExample.OpenProblems.Resolved.LpDense
import TopologyByExample.OpenProblems.Resolved.NormalDense

/-!
# Perfect normality of the dual space `L_p(X)`

If the space `L_p(X)` of continuous linear functionals on `C_p(X)` is normal, then all closed
discrete subsets of the finite powers of `X` are countable; if it is perfectly normal, then the
finite powers of `X` have countable spread. Under the Proper Forcing Axiom it follows that all
iterated function spaces over `X` are hereditarily separable and hereditarily Lindelöf. This gives
positive answers, under that axiom, to three questions of Tkachuk.

For the first statement take an uncountable closed discrete set of tuples `T α`, indexed by the
countable ordinals. The functionals belonging to the pairs `(T α, T β)` with `α < β`, and to those
with `β < α`, form disjoint closed sets in `L_p(X)`. If they are separated by countably many basic
open sets, then by a counting argument one of these contains functionals of both kinds.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LpPerfect

open TopologyByExample.SetTheory SpreadPowers TkachukCpOpenProblems LpEmbedding NormalDense

variable {X : Type} [TopologicalSpace X]

private theorem exists_unbounded_fibre {Q : Type} [Countable Q] (q : OmegaOne → Q) :
    ∃ c, ∀ ξ, ∃ α, ξ < α ∧ q α = c := by
  by_contra! h
  choose b hb using h
  obtain ⟨m, hm⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  obtain ⟨α, hα⟩ := exists_gt m
  exact hb (q α) α ((hm (mem_range_self _)).trans_lt hα) rfl

private theorem sum_split {n : ℕ} (T : OmegaOne → Fin n → X) (f : CpSpace X) (α β : OmegaOne) :
    (comb weight (Sum.elim (T α) (T β))).val.val f =
      ∑ i, weight (Sum.inl i : Fin n ⊕ Fin n) * f.val (T α i) +
        ∑ i, weight (Sum.inr i : Fin n ⊕ Fin n) * f.val (T β i) :=
  Fintype.sum_sum_type fun i ↦ weight i * f.val (Sum.elim (T α) (T β) i)

/-- The functionals of a set of pairs from a closed discrete family form a closed set. -/
private theorem isClosed_pairs [T35Space X] {n : ℕ} {T : OmegaOne → Fin n → X}
    (hT : LocallyFinite fun α ↦ ({T α} : Set (Fin n → X))) (S : Set (OmegaOne × OmegaOne)) :
    IsClosed ((fun p : OmegaOne × OmegaOne ↦
      (comb weight (Sum.elim (T p.1) (T p.2)) : LpSpace X)) '' S) := by
  have h1 : IsClosed (⋃ p : S, ({Sum.elim (T p.val.1) (T p.val.2)} : Set (Fin n ⊕ Fin n → X))) := by
    refine LocallyFinite.isClosed_iUnion (fun y ↦ ?_) fun _ ↦ isClosed_singleton
    obtain ⟨U, hU, hUf⟩ := hT fun i ↦ y (Sum.inl i)
    obtain ⟨V, hV, hVf⟩ := hT fun i ↦ y (Sum.inr i)
    have c1 : Continuous fun (z : Fin n ⊕ Fin n → X) i ↦ z (Sum.inl i) :=
      continuous_pi fun i ↦ continuous_apply _
    have c2 : Continuous fun (z : Fin n ⊕ Fin n → X) i ↦ z (Sum.inr i) :=
      continuous_pi fun i ↦ continuous_apply _
    refine ⟨_, inter_mem (c1.continuousAt.preimage_mem_nhds hU)
      (c2.continuousAt.preimage_mem_nhds hV), ?_⟩
    refine ((hUf.prod hVf).preimage Subtype.val_injective.injOn).subset ?_
    rintro p ⟨z, hz, hzU, hzV⟩
    have hz : z = _ := hz
    subst hz
    exact ⟨⟨_, rfl, hzU⟩, ⟨_, rfl, hzV⟩⟩
  have h2 := isClosedMap_comb _ h1
  convert h2 using 1
  ext ℓ
  simp only [mem_image, mem_iUnion, mem_singleton_iff, Subtype.exists]
  constructor
  · rintro ⟨p, hp, rfl⟩
    exact ⟨_, ⟨p, hp, rfl⟩, rfl⟩
  · rintro ⟨_, ⟨p, hp, rfl⟩, rfl⟩
    exact ⟨p, hp, rfl⟩

/-- If `L_p(X)` is normal, then no finite power of `X` contains an uncountable closed discrete
family. -/
private theorem not_locallyFinite [T35Space X] [NormalSpace (LpSpace X)] {n : ℕ}
    {T : OmegaOne → Fin n → X} (hinj : Function.Injective T)
    (hT : LocallyFinite fun α ↦ ({T α} : Set (Fin n → X))) : False := by
  obtain ⟨H, b, hb⟩ := exists_isDenseInducing (X := X)
  obtain ⟨J, _, F, I, hI, hA, hB⟩ := exists_boxes hb (isClosed_pairs hT {p | p.1 < p.2})
    (isClosed_pairs hT {p | p.2 < p.1}) (by
      rw [disjoint_left]
      rintro _ ⟨p, hp, rfl⟩ ⟨q, hq, h⟩
      have h1 := comb_injective h
      have h2 : q.1 = p.1 := hinj (funext fun i ↦ congrFun h1 (Sum.inl i))
      have h3 : q.2 = p.2 := hinj (funext fun i ↦ congrFun h1 (Sum.inr i))
      have hq : q.2 < q.1 := hq
      rw [h2, h3] at hq
      exact lt_asymm hq hp)
  let u (h : H) (α : OmegaOne) : ℝ :=
    ∑ i, weight (Sum.inl i : Fin n ⊕ Fin n) * (b h).val (T α i)
  let v (h : H) (α : OmegaOne) : ℝ :=
    ∑ i, weight (Sum.inr i : Fin n ⊕ Fin n) * (b h).val (T α i)
  choose s hs using fun α : OmegaOne ↦ exists_gt α
  have hcode (α : OmegaOne) : ∃ q : Σ j : J, countableBasis (F j → ℝ) × countableBasis (F j → ℝ),
      (fun h : F q.1 ↦ u h α) ∈ q.2.1.val ∧ (fun h : F q.1 ↦ v h (s α)) ∈ q.2.2.val ∧
      ∀ x ∈ q.2.1.val, ∀ y ∈ q.2.2.val, ∀ h : F q.1, x h + y h ∈ I q.1 h := by
    obtain ⟨j, hj⟩ := hA _ ⟨(α, s α), hs α, rfl⟩
    have hO : IsOpen {p : (F j → ℝ) × (F j → ℝ) | ∀ h : F j, p.1 h + p.2 h ∈ I j h} := by
      rw [ofPred_forall]
      exact isOpen_iInter_of_finite fun h ↦ (hI j h).preimage
        (((continuous_apply h).comp continuous_fst).add ((continuous_apply h).comp continuous_snd))
    obtain ⟨P, Q, hP, hQ, h1, h2, h3⟩ := isOpen_prod_iff.1 hO (fun h ↦ u h α) (fun h ↦ v h (s α))
      fun h ↦ by
        have := hj h.val h.property
        dsimp only at this
        rwa [sum_split] at this
    obtain ⟨P', hP', h1', hPP⟩ := (isBasis_countableBasis _).exists_subset_of_mem_open h1 hP
    obtain ⟨Q', hQ', h2', hQQ⟩ := (isBasis_countableBasis _).exists_subset_of_mem_open h2 hQ
    exact ⟨⟨j, ⟨P', hP'⟩, ⟨Q', hQ'⟩⟩, h1', h2', fun x hx y hy ↦
      show (x, y) ∈ {p : (F j → ℝ) × (F j → ℝ) | ∀ h : F j, p.1 h + p.2 h ∈ I j h} from
        h3 ⟨hPP hx, hQQ hy⟩⟩
  choose q hq1 hq2 hq3 using hcode
  obtain ⟨c, hc⟩ := exists_unbounded_fibre q
  obtain ⟨α, -, hα⟩ := hc ⊥
  obtain ⟨β, hαβ, hβ⟩ := hc (s α)
  refine hB _ ⟨(β, s α), hαβ, rfl⟩ c.1 fun h hh ↦ ?_
  dsimp only
  rw [sum_split]
  have h1 := hq1 β
  have h2 := hq2 α
  have h3 := hq3 α
  rw [hβ] at h1
  rw [hα] at h2 h3
  exact h3 _ h1 _ h2 ⟨h, hh⟩

/-- If `L_p(X)` is perfectly normal, then the finite powers of `X` have countable spread. -/
theorem countableSpread_power [T35Space X] [PerfectlyNormalSpace (LpSpace X)] (n : ℕ) :
    CountableSpread (Fin n → X) := by
  refine ⟨fun D hD ↦ ?_⟩
  choose! V hV hVD using isDiscrete_iff_forall_mem_exists_isOpen.1 hD
  have hG : IsOpen (⋃ d ∈ D, V d) := isOpen_biUnion fun d hd ↦ hV d hd
  have hemb := isClosedEmbedding_comb (X := X) (ι := Fin n)
  obtain ⟨T, hT, hTc, he⟩ := PerfectlyNormalSpace.closed_gdelta
    (hemb.isClosedMap _ hG.isClosed_compl)
  by_contra hn
  obtain ⟨t, ht, hE⟩ : ∃ t ∈ T, ¬ (D ∩ (comb weight ⁻¹' t)ᶜ).Countable := by
    by_contra! h
    refine hn ((hTc.biUnion h).mono fun d hd ↦ ?_)
    have h1 : comb weight d ∉ ⋂₀ T := by
      rw [← he]
      rintro ⟨y, hy, hyd⟩
      rw [hemb.injective hyd] at hy
      exact hy (mem_iUnion₂.2 ⟨d, hd, ((hVD d hd).ge rfl).1⟩)
    simp only [mem_sInter, not_forall] at h1
    obtain ⟨t, ht, hdt⟩ := h1
    exact mem_iUnion₂.2 ⟨t, ht, hd, hdt⟩
  set E := D ∩ (comb weight ⁻¹' t)ᶜ
  have hle : Cardinal.mk OmegaOne ≤ Cardinal.mk E := by
    rw [OmegaOne, Cardinal.mk_toType, Ordinal.card_omega, ← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt (not_le.1 fun h ↦ hE (Cardinal.mk_le_aleph0_iff.1 h).to_set)
  obtain ⟨f⟩ := (Cardinal.le_def _ _).1 hle
  refine not_locallyFinite (T := fun α ↦ (f α).val) (Subtype.val_injective.comp f.injective)
    fun x ↦ ?_
  by_cases hx : x ∈ ⋃ d ∈ D, V d
  · obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.1 hx
    refine ⟨V d, (hV d hd).mem_nhds hxd, Set.Subsingleton.finite ?_⟩
    have h1 (α) (hα : (({(f α).val} : Set (Fin n → X)) ∩ V d).Nonempty) : (f α).val = d := by
      obtain ⟨y, rfl, hy⟩ := hα
      exact (hVD d hd).le ⟨hy, (f α).property.1⟩
    exact fun α hα β hβ ↦ f.injective (Subtype.ext ((h1 α hα).trans (h1 β hβ).symm))
  · have hxt : comb weight x ∈ t := by
      have : comb weight x ∈ ⋂₀ T := he ▸ mem_image_of_mem _ hx
      exact this t ht
    refine ⟨comb weight ⁻¹' t, ((hT t ht).preimage hemb.continuous).mem_nhds hxt,
      Set.finite_empty.subset ?_⟩
    rintro α ⟨y, rfl, hy⟩
    exact (f α).property.2 hy

private theorem powers_of_lp [T35Space X] (hPFA : PFA) [PerfectlyNormalSpace (LpSpace X)] :
    ClosedSeparablePFA.Powers X := fun n ↦
  have := countableSpread_power (X := X) n
  NoS.pfa_regular hPFA

/-- **TBE-OP-3211**, positive answer under the Proper Forcing Axiom. -/
theorem op3211 (hPFA : PFA) : LpPerfectlyNormalImpliesCpClosedSeparable := fun _ _ _ _ F _ ↦
  (powers_of_lp hPFA).separable.out F

/-- **TBE-OP-2766**, positive answer under the Proper Forcing Axiom. -/
theorem op2766 (hPFA : PFA) : LpPerfectlyNormalImpliesCpCpPerfectlyNormal := fun X _ _ _ ↦ by
  have : HereditarilyLindelofSpace (CpSpace (CpSpace X)) := (powers_of_lp hPFA).cpcp hPFA
  have : T35Space (CpSpace (CpSpace X)) :=
    inferInstanceAs (T35Space {f : CpSpace X → ℝ // Continuous f})
  exact perfectlyNormalSpace

/-- The linear functionals form a closed subspace of `C_p(C_p(X))`. -/
private theorem isClosedEmbedding_lp : IsClosedEmbedding
    (Subtype.val : LpSpace X → CpSpace (CpSpace X)) := by
  have hc (f : CpSpace X) : Continuous fun φ : CpSpace (CpSpace X) ↦ φ.val f :=
    (continuous_apply f).comp (continuous_subtypeVal : Continuous (Subtype.val :
      {f : CpSpace X → ℝ // Continuous f} → CpSpace X → ℝ))
  have h : IsClosed {φ : CpSpace (CpSpace X) |
      (∀ f g : CpSpace X, φ.val ⟨fun t ↦ f.val t + g.val t, f.property.add g.property⟩ =
        φ.val f + φ.val g) ∧
      ∀ (c : ℝ) (f : CpSpace X), φ.val ⟨fun t ↦ c * f.val t,
        (continuous_const : Continuous fun _ : X ↦ c).mul f.property⟩ = c * φ.val f} := by
    simp only [ofPred_and, ofPred_forall]
    exact (isClosed_iInter fun f ↦ isClosed_iInter fun g ↦
        isClosed_eq (hc _) ((hc f).add (hc g))).inter
      (isClosed_iInter fun a ↦ isClosed_iInter fun f ↦
        isClosed_eq (hc _) (continuous_const.mul (hc f)))
  exact h.isClosedEmbedding_subtypeVal

/-- **TBE-OP-3903**, positive answer under the Proper Forcing Axiom. -/
theorem op3903 (hPFA : PFA) : CpCpPerfectlyNormalImpliesCpCpCpClosedSeparable :=
  fun X _ _ _ F _ ↦ by
    have hemb := isClosedEmbedding_lp (X := X)
    have : NormalSpace (LpSpace X) := hemb.normalSpace
    have : PerfectlyNormalSpace (LpSpace X) := ⟨fun s hs ↦ by
      have := (PerfectlyNormalSpace.closed_gdelta (hemb.isClosedMap s hs)).preimage hemb.continuous
      rwa [preimage_image_eq _ hemb.injective] at this⟩
    exact (((powers_of_lp hPFA).cp hPFA).cp hPFA).separable.out F

end TopologyByExample.OpenProblems.Resolved.LpPerfect

end
