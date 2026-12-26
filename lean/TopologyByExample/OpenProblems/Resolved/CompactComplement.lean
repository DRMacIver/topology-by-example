/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import all TopologyByExample.Theorems.AlphaProperties

/-!
# A Cantor cube times the natural numbers, with compact sets as closed sets

Let `Z` be the product of the Cantor cube indexed by the functions from `ℕ` to `ℕ` with the
discrete space `ℕ`, and take as proper closed sets the compact sets. Nonempty open sets are dense
and have compact complements, so the space is basically disconnected and has a countable `π`-base.
Exchanging two small clopen sets by a translation shows that it is strongly locally homogeneous.
The points `q n m`, where `q n m f` says whether `f n = m`, converge to zero for each `n`. If a
subset of their union contains almost all points of the `n`-th sequence for infinitely many `n`,
then it has infinitely many points in a compact set that does not contain zero.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CompactComplement

/-- The product with its usual topology. -/
private abbrev Cube : Type := ((ℕ → ℕ) → Bool) × ℕ

/-- The topology whose proper closed sets are the compact sets. -/
@[implicit_reducible] private def coarseTopology : TopologicalSpace Cube where
  IsOpen U := U.Nonempty → IsCompact (Uᶜ : Set Cube)
  isOpen_univ := fun _ ↦ by
    rw [compl_univ]
    exact isCompact_empty
  isOpen_inter (_ _ : Set Cube) hU hV := fun ⟨x, hx⟩ ↦ by
    rw [compl_inter]
    exact (hU ⟨x, hx.1⟩).union (hV ⟨x, hx.2⟩)
  isOpen_sUnion S hS := fun ⟨x, U, hU, hx⟩ ↦ by
    refine (hS U hU ⟨x, hx⟩).of_isClosed_subset ?_
      (compl_subset_compl.mpr (subset_sUnion_of_mem hU))
    rw [compl_sUnion]
    refine isClosed_sInter ?_
    rintro _ ⟨V, hV, rfl⟩
    obtain rfl | hne := V.eq_empty_or_nonempty
    · rw [compl_empty]
      exact isClosed_univ
    · exact (hS V hV hne).isClosed

/-- The product with the coarse topology. -/
private def Coarse : Type := Cube

private instance : TopologicalSpace Coarse := coarseTopology

private theorem isOpen_coarse {U : Set Coarse} :
    IsOpen U ↔ (U.Nonempty → IsCompact (Uᶜ : Set Cube)) := Iff.rfl

private theorem isOpen_cube {U : Set Coarse} (hU : IsOpen U) : IsOpen (X := Cube) U := by
  obtain rfl | hne := U.eq_empty_or_nonempty
  · exact isOpen_empty
  · exact isClosed_compl_iff.mp (isOpen_coarse.mp hU hne).isClosed

/-- The levels above a given one. -/
private def High (n : ℕ) : Set Coarse := {x | n < x.2}

private theorem isOpen_high (n : ℕ) : IsOpen (High n) := by
  refine isOpen_coarse.mpr fun _ ↦ ?_
  have : ((High n)ᶜ : Set Cube) = univ ×ˢ Iic n := by
    ext x
    exact ⟨fun (h : ¬ n < x.2) ↦ ⟨trivial, not_lt.mp h⟩, fun h ↦ (not_lt.mpr h.2 : ¬ n < x.2)⟩
  rw [this]
  exact isCompact_univ.prod (finite_Iic n).isCompact

private theorem exists_high {U : Set Coarse} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ n, High n ⊆ U := by
  obtain ⟨n, hn⟩ := ((isOpen_coarse.mp hU hne).image continuous_snd).bddAbove
  refine ⟨n, fun x hx ↦ ?_⟩
  by_contra h
  exact (show n < x.2 from hx).not_ge (hn ⟨x, h, rfl⟩)

private theorem countablePiCharacter : CountablePiCharacter Coarse := by
  refine ⟨fun x ↦ ⟨range High, ⟨?_, fun U hU hx ↦ ?_⟩, countable_range _⟩⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨isOpen_high n, (fun _ ↦ false, n + 1), Nat.lt_succ_self n⟩
  · obtain ⟨n, hn⟩ := exists_high hU ⟨x, hx⟩
    exact ⟨_, mem_range_self n, hn⟩

private theorem basicallyDisconnected : BasicallyDisconnectedSpace Coarse := by
  refine ⟨fun U hU ↦ ?_⟩
  have ho : IsOpen U := by
    rw [← isClosed_compl_iff]
    exact ZeroSets.IsZeroSet.isClosed hU
  obtain rfl | hne := U.eq_empty_or_nonempty
  · rw [closure_empty]
    exact isOpen_empty
  · have : closure U = univ := eq_univ_of_forall fun x ↦ mem_closure_iff.mpr fun V hV hx ↦ by
      obtain ⟨n, hn⟩ := exists_high ho hne
      obtain ⟨m, hm⟩ := exists_high hV ⟨x, hx⟩
      exact ⟨(fun _ ↦ false, max n m + 1), hm (show m < max n m + 1 by omega),
        hn (show n < max n m + 1 by omega)⟩
    rw [this]
    exact isOpen_univ

/-! ### Homogeneity -/

/-- An involutive continuous map of the product is a homeomorphism of the coarse space. -/
private def coarseHomeo (h : Cube → Cube) (hc : Continuous h) (hi : Function.Involutive h) :
    Coarse ≃ₜ Coarse where
  toEquiv := hi.toPerm
  continuous_toFun := by
    refine continuous_def.mpr fun U hU ↦ isOpen_coarse.mpr fun ⟨x, hx⟩ ↦ ?_
    have := (isOpen_coarse.mp hU ⟨_, hx⟩).image hc
    rwa [image_eq_preimage_of_inverse hi.leftInverse hi.rightInverse] at this
  continuous_invFun := by
    refine continuous_def.mpr fun U hU ↦ isOpen_coarse.mpr fun ⟨x, hx⟩ ↦ ?_
    have := (isOpen_coarse.mp hU ⟨_, hx⟩).image hc
    rwa [image_eq_preimage_of_inverse hi.leftInverse hi.rightInverse] at this

/-- A cylinder in one level. -/
private def Cyl (F : Finset (ℕ → ℕ)) (a : Cube) : Set Cube :=
  {x | (∀ f ∈ F, x.1 f = a.1 f) ∧ x.2 = a.2}

private theorem isClopen_cyl (F : Finset (ℕ → ℕ)) (a : Cube) : IsClopen (Cyl F a) := by
  have : Cyl F a = (⋂ f ∈ F, {x : Cube | x.1 f = a.1 f}) ∩ {x | x.2 = a.2} := by
    ext x
    simp [Cyl]
  rw [this]
  refine IsClopen.inter (isClopen_biInter_finset fun f _ ↦ ?_) ?_
  · exact (isClopen_discrete {a.1 f}).preimage ((continuous_apply f).comp continuous_fst)
  · exact (isClopen_discrete {a.2}).preimage continuous_snd

private theorem exists_cyl {U : Set Cube} (hU : IsOpen U) {a : Cube} (ha : a ∈ U) :
    ∃ F, Cyl F a ⊆ U := by
  obtain ⟨u, v, hu, hv, hau, hav, huv⟩ := isOpen_prod_iff.mp hU a.1 a.2 ha
  obtain ⟨F, w, hw, hs⟩ := isOpen_pi_iff.mp hu a.1 hau
  refine ⟨F, fun x hx ↦ huv ⟨hs fun f hf ↦ ?_, ?_⟩⟩
  · rw [hx.1 f hf]
    exact (hw f hf).2
  · rw [hx.2]
    exact hav

private theorem cyl_anti {F F' : Finset (ℕ → ℕ)} (h : F ⊆ F') (a : Cube) : Cyl F' a ⊆ Cyl F a :=
  fun _ hx ↦ ⟨fun f hf ↦ hx.1 f (h hf), hx.2⟩

open scoped Classical in
/-- Exchange the cylinders at `a` and `b` by a translation. -/
private noncomputable def swap (F : Finset (ℕ → ℕ)) (a b x : Cube) : Cube :=
  if x ∈ Cyl F a then (fun f ↦ xor (x.1 f) (xor (a.1 f) (b.1 f)), b.2)
  else if x ∈ Cyl F b then (fun f ↦ xor (x.1 f) (xor (a.1 f) (b.1 f)), a.2) else x

private theorem continuous_swap (F : Finset (ℕ → ℕ)) (a b : Cube) : Continuous (swap F a b) := by
  classical
  have ht : ∀ n : ℕ, Continuous fun x : Cube ↦
      ((fun f ↦ xor (x.1 f) (xor (a.1 f) (b.1 f)), n) : Cube) := fun n ↦ by
    refine Continuous.prodMk (continuous_pi fun f ↦ ?_) continuous_const
    exact (continuous_of_discreteTopology (f := fun c : Bool ↦ xor c (xor (a.1 f) (b.1 f)))).comp
      ((continuous_apply f).comp continuous_fst)
  refine Continuous.if (fun x hx ↦ ?_) (ht _) (Continuous.if (fun x hx ↦ ?_) (ht _) continuous_id)
  · rw [show {x | x ∈ Cyl F a} = Cyl F a from rfl, (isClopen_cyl F a).frontier_eq] at hx
    exact hx.elim
  · rw [show {x | x ∈ Cyl F b} = Cyl F b from rfl, (isClopen_cyl F b).frontier_eq] at hx
    exact hx.elim

private theorem swap_involutive {F : Finset (ℕ → ℕ)} {a b : Cube}
    (hd : Disjoint (Cyl F a) (Cyl F b)) : Function.Involutive (swap F a b) := by
  classical
  intro x
  by_cases ha : x ∈ Cyl F a
  · have hs : swap F a b x = (fun f ↦ xor (x.1 f) (xor (a.1 f) (b.1 f)), b.2) := ite_eq_left ha
    have hb : swap F a b x ∈ Cyl F b := by
      rw [hs]
      refine ⟨fun f hf ↦ ?_, rfl⟩
      dsimp only
      rw [ha.1 f hf, ← Bool.xor_assoc, Bool.xor_self, Bool.false_xor]
    have hb' : swap F a b x ∉ Cyl F a := fun h ↦ disjoint_left.mp hd h hb
    have h₂ : swap F a b (swap F a b x) =
        (fun f ↦ xor ((swap F a b x).1 f) (xor (a.1 f) (b.1 f)), a.2) :=
      (ite_eq_right hb').trans (ite_eq_left hb)
    rw [h₂, hs]
    refine Prod.ext (funext fun f ↦ ?_) ha.2.symm
    simp
  · by_cases hb : x ∈ Cyl F b
    · have hs : swap F a b x = (fun f ↦ xor (x.1 f) (xor (a.1 f) (b.1 f)), a.2) :=
        (ite_eq_right ha).trans (ite_eq_left hb)
      have ha' : swap F a b x ∈ Cyl F a := by
        rw [hs]
        refine ⟨fun f hf ↦ ?_, rfl⟩
        dsimp only
        rw [hb.1 f hf, Bool.xor_comm (a.1 f), ← Bool.xor_assoc, Bool.xor_self, Bool.false_xor]
      have h₂ : swap F a b (swap F a b x) =
          (fun f ↦ xor ((swap F a b x).1 f) (xor (a.1 f) (b.1 f)), b.2) := ite_eq_left ha'
      rw [h₂, hs]
      refine Prod.ext (funext fun f ↦ ?_) hb.2.symm
      simp
    · have hs : swap F a b x = x := (ite_eq_right ha).trans (ite_eq_right hb)
      rw [hs, hs]

private theorem slh : StronglyLocallyHomogeneousSpace Coarse := by
  classical
  refine ⟨fun x W hW hx ↦ ⟨W, hW, hx, subset_rfl, fun a ha b hb ↦ ?_⟩⟩
  by_cases hab : a = b
  · exact ⟨Homeomorph.refl _, hab, fun _ _ ↦ rfl⟩
  obtain ⟨F₁, hF₁⟩ := exists_cyl (isOpen_cube hW) ha
  obtain ⟨F₂, hF₂⟩ := exists_cyl (isOpen_cube hW) hb
  obtain ⟨F₃, hF₃⟩ := exists_cyl (U := {(b : Cube)}ᶜ) isOpen_compl_singleton hab
  -- coordinates that separate `a` and `b` in addition to those that describe `W`
  obtain ⟨F, h₁, h₂, hd⟩ : ∃ F, F₁ ⊆ F ∧ F₂ ⊆ F ∧ Disjoint (Cyl F a) (Cyl F b) := by
    refine ⟨F₁ ∪ F₂ ∪ F₃, fun f hf ↦ by simp [hf], fun f hf ↦ by simp [hf],
      disjoint_left.mpr fun y hy hy' ↦ ?_⟩
    refine hF₃ (show b ∈ Cyl F₃ a from ⟨fun f hf ↦ ?_, hy'.2.symm.trans hy.2⟩) rfl
    have hf' : f ∈ F₁ ∪ F₂ ∪ F₃ := by simp [hf]
    exact (hy'.1 f hf').symm.trans (hy.1 f hf')
  refine ⟨coarseHomeo _ (continuous_swap F a b) (swap_involutive hd), ?_, fun z hz ↦ ?_⟩
  · have : swap F a b a = (fun f ↦ xor (a.1 f) (xor (a.1 f) (b.1 f)), b.2) :=
      ite_eq_left ⟨fun _ _ ↦ rfl, rfl⟩
    refine this.trans (Prod.ext (funext fun f ↦ ?_) rfl)
    simp
  · exact (ite_eq_right fun h ↦ hz (hF₁ (cyl_anti h₁ a h))).trans
      (ite_eq_right fun h ↦ hz (hF₂ (cyl_anti h₂ b h)))

/-! ### Failure of the amalgamation properties -/

private def q (n m : ℕ) : Coarse := (fun f ↦ decide (f n = m), 0)

private def zero : Coarse := (fun _ ↦ false, 0)

private def cubeZero : Cube := (fun _ ↦ false, 0)

private def cubeQ (n m : ℕ) : Cube := (fun f ↦ decide (f n = m), 0)

private theorem q_injective {n m n' m' : ℕ} (h : q n m = q n' m') : n = n' ∧ m = m' := by
  have h' : ∀ f : ℕ → ℕ, (f n = m ↔ f n' = m') := fun f ↦ by
    have := congrFun (congrArg Prod.fst h) f
    exact decide_eq_decide.mp this
  have hn : n = n' := by
    by_contra hne
    have := (h' (Function.update (fun _ ↦ m' + 1) n m)).mp (Function.update_self _ _ _)
    rw [Function.update_of_ne (Ne.symm hne)] at this
    omega
  subst hn
  exact ⟨rfl, (h' fun _ ↦ m).mp rfl⟩

private theorem converges (n : ℕ) : Alpha.Converges zero (range (q n)) := by
  intro U hU
  obtain ⟨V, hVU, hV, h0⟩ := mem_nhds_iff.mp hU
  have ht : Tendsto (cubeQ n) cofinite (𝓝 cubeZero) := by
    refine Tendsto.prodMk_nhds (tendsto_pi_nhds.mpr fun f ↦ ?_) tendsto_const_nhds
    refine tendsto_nhds_of_eventually_eq ?_
    refine (finite_singleton (f n)).subset fun m hm ↦ ?_
    by_contra h
    exact hm (decide_eq_false fun h' ↦ h h'.symm)
  have hfin := ht.eventually_mem ((isOpen_cube hV).mem_nhds h0)
  refine (Set.Finite.image (q n) hfin).subset ?_
  rintro _ ⟨⟨m, rfl⟩, hm⟩
  exact ⟨m, fun h ↦ hm (hVU h), rfl⟩

private theorem not_captured {A : Set Coarse} (hA : Alpha.Converges zero A)
    (hI : {n | (range (q n) \ A).Finite}.Infinite) : False := by
  set I := {n | (range (q n) \ A).Finite} with hIdef
  have hm : ∀ n, ∃ m, n ∈ I → q n m ∈ A := by
    intro n
    by_cases hn : n ∈ I
    · have hinf : (range (q n)).Infinite :=
        infinite_range_of_injective fun _ _ h ↦ (q_injective h).2
      by_contra! h
      refine hinf (hn.subset ?_)
      rintro _ ⟨m, rfl⟩
      exact ⟨⟨m, rfl⟩, (h m).2⟩
    · exact ⟨0, fun h ↦ (hn h).elim⟩
  choose f hf using hm
  let C : Set Cube := {x | x.1 f = true ∧ x.2 = 0}
  have hC : IsCompact C := by
    refine (isCompact_univ.prod (finite_singleton 0).isCompact).of_isClosed_subset ?_
      fun x hx ↦ ⟨trivial, hx.2⟩
    exact (isClosed_eq ((continuous_apply f).comp continuous_fst) continuous_const).inter
      (isClosed_eq continuous_snd continuous_const)
  have hopen : IsOpen (X := Coarse) Cᶜ := isOpen_coarse.mpr fun _ ↦
    (compl_compl C).symm ▸ hC
  have h0 : zero ∈ (Cᶜ : Set Coarse) := fun h ↦ Bool.false_ne_true h.1
  refine (hI.image (f := fun n ↦ q n (f n)) fun a _ b _ h ↦ (q_injective h).1)
    ((hA _ (hopen.mem_nhds h0)).subset ?_)
  rintro _ ⟨n, hn, rfl⟩
  exact ⟨hf n hn, fun h ↦ h ⟨decide_eq_true rfl, rfl⟩⟩

private theorem hypotheses (n : ℕ) : (range (q n)).Countable ∧ (range (q n)).Infinite ∧
    Alpha.Converges zero (range (q n)) :=
  ⟨countable_range _, infinite_range_of_injective fun _ _ h ↦ (q_injective h).2, converges n⟩

open FrontierMined in
/-- A strongly locally homogeneous space of countable `π`-character need not have the
property `α₁`. -/
theorem op11488 : RankedTriple0943 := by
  refine ⟨Coarse, inferInstance, fun h ↦ ?_, countablePiCharacter, slh⟩
  obtain ⟨A, -, -, -, hA, hc⟩ := h.out zero _ hypotheses (fun h ↦ nomatch h)
  have hc' : ∀ n, (range (q n) \ A).Finite := hc
  exact not_captured hA (infinite_univ.mono fun n _ ↦ hc' n)

open FrontierMined in
/-- A strongly locally homogeneous basically disconnected space need not have the property
`α₁.₅`. -/
theorem op11495 : RankedTriple0975 := by
  refine ⟨Coarse, inferInstance, fun h ↦ ?_, basicallyDisconnected, slh⟩
  obtain ⟨A, -, -, -, hA, hc⟩ := h.out zero _ hypotheses fun _ m n hmn ↦ by
    refine disjoint_left.mpr ?_
    rintro _ ⟨i, rfl⟩ ⟨j, h⟩
    exact hmn (q_injective h).1.symm
  exact not_captured hA hc

end TopologyByExample.OpenProblems.Resolved.CompactComplement
