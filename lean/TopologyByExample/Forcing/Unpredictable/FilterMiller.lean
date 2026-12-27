/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
public import TopologyByExample.Forcing.JointProfiles.SouslinFree
public import TopologyByExample.Forcing.Unpredictable.LocalSwap
import TopologyByExample.Forcing.Unpredictable.Trees

/-!
# The unpredictability principle in the filter Miller models

The conditions of the forcing with big families are trees of finite sets of natural numbers. If the
stem of a condition has a positive member, then adding `0` to all nodes which do not contain it, or
removing it from all nodes, gives another condition. This is an automorphism of order two of a
dense open set of conditions. It moves the conditions whose stem contains `0` to incompatible ones.
So the unpredictability principle holds in the models of Souslin's hypothesis obtained from this
forcing, together with their profiles.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel ProperIteration CoherentNormality UniverseProfile FilterMiller

variable {s t z x o : Finset ℕ} {p q : Pre}

/-! ### Changing one member -/

/-- Change the membership of `0` in a finite set. -/
private def toggle (s : Finset ℕ) : Finset ℕ := (s \ {0}) ∪ ({0} \ s)

/-- The set has a positive member. -/
private def Pos (s : Finset ℕ) : Prop := ∃ a ∈ s, 1 ≤ a

private theorem mem_toggle {a : ℕ} : a ∈ toggle s ↔ (a ∈ s ↔ a ≠ 0) := by
  simp only [toggle, Finset.mem_union, Finset.mem_sdiff, Finset.mem_singleton]
  by_cases h : a = 0 <;> by_cases h' : a ∈ s <;> simp_all

private theorem toggle_toggle (s : Finset ℕ) : toggle (toggle s) = s := by
  ext a
  rw [mem_toggle, mem_toggle]
  tauto

private theorem Pos.toggle (h : Pos s) : Pos (toggle s) := by
  obtain ⟨a, ha, h1⟩ := h
  exact ⟨a, mem_toggle.mpr (iff_of_true ha (by omega)), h1⟩

private theorem Pos.ext (h : Pos s) (hst : Ext s t) : Pos t := by
  obtain ⟨a, ha, h1⟩ := h
  exact ⟨a, hst.1 ha, h1⟩

private theorem ext_zero (h : Pos s) (hst : Ext s t) : 0 ∈ t ↔ 0 ∈ s := by
  refine ⟨fun h0 ↦ ?_, fun h0 ↦ hst.1 h0⟩
  by_contra h1
  obtain ⟨a, ha, -⟩ := h
  exact absurd (hst.2 0 h0 h1 a ha) (Nat.not_lt_zero a)

private theorem ext_toggle (h : Pos s) (hst : Ext s t) : Ext (toggle s) (toggle t) := by
  have h0 := ext_zero h hst
  refine ⟨fun a ha ↦ ?_, fun b hb hbs a ha ↦ ?_⟩
  · rw [mem_toggle] at ha ⊢
    by_cases ha0 : a = 0
    · subst ha0
      tauto
    · exact iff_of_true (hst.1 (ha.mpr ha0)) ha0
  · rw [mem_toggle] at hb hbs ha
    have hb0 : b ≠ 0 := by
      rintro rfl
      tauto
    have hbt := hb.mpr hb0
    by_cases ha0 : a = 0
    · omega
    · exact hst.2 b hbt (by tauto) a (ha.mpr ha0)

private theorem below_toggle (h : Pos s) (hz : Below s z) : Below (toggle s) z := fun a ha b hb ↦ by
  obtain ⟨a', ha', h1⟩ := h
  have h2 := hz a' ha' b hb
  by_cases ha0 : a = 0
  · omega
  · exact hz a ((mem_toggle.mp ha).mpr ha0) b hb

private theorem toggle_union (h : Pos s) (hx : Below s x) : toggle (s ∪ x) = toggle s ∪ x := by
  ext a
  have hx0 : a ∈ x → a ≠ 0 := by
    rintro ha rfl
    obtain ⟨a', ha', -⟩ := h
    exact absurd (hx a' ha' 0 ha) (Nat.not_lt_zero _)
  rw [mem_toggle, Finset.mem_union, Finset.mem_union, mem_toggle]
  tauto

/-- The pair with the changed nodes. -/
private def swapPre (p : Pre) : Pre := ⟨p.Z, {s | toggle s ∈ p.S}⟩

private theorem swapPre_swapPre (p : Pre) : swapPre (swapPre p) = p := by
  ext s
  · rfl
  · change toggle (toggle s) ∈ p.S ↔ _
    rw [toggle_toggle]

private theorem cond_swapPre (h : Cond p o) (ho : Pos o) : Cond (swapPre p) (toggle o) where
  big := h.big
  stem := by
    change toggle (toggle o) ∈ p.S
    rw [toggle_toggle]
    exact h.stem
  ext s hs := by
    have h1 := ext_toggle ho (h.ext _ hs)
    rwa [toggle_toggle] at h1
  step s hs z hz hsz := by
    have h1 : Pos s := by
      have h2 := (ho.ext (h.ext _ hs)).toggle
      rwa [toggle_toggle] at h2
    obtain ⟨x, hx, h0, h2⟩ := h.step _ hs z hz (below_toggle h1 hsz)
    refine ⟨x, hx, h0, ?_⟩
    change toggle (s ∪ x) ∈ p.S
    rwa [toggle_union h1 (hsz.mono hx)]

private theorem below_swapPre (h : Below' q p) : Below' (swapPre q) (swapPre p) :=
  ⟨h.refine, fun _ hs ↦ h.sub hs⟩

private theorem realP_swapPre {N : Set ZFSet.{u}} [TransitiveModel N] (h : RealP N p) :
    RealP N (swapPre p) := by
  have h1 := PTerm.const h
  refine PTerm.real (P := fun _ ↦ swapPre p) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
  unfold swapPre toggle
  pdef [h1]

/-! ### The formula -/

/-- The parameters: those of the order, the graph of the change, and the sets with a positive
member. -/
private noncomputable def params : ℕ → ZFSet.{u}
  | 0 => par 0
  | 1 => par 1
  | 2 => par 2
  | 3 => par 3
  | 4 => par 4
  | 5 => par 5
  | 6 => par 6
  | 7 => par 7
  | 8 => par 8
  | 9 => graph fun s t : Finset ℕ ↦ t = toggle s
  | _ => st {s : Finset ℕ | Pos s}

private theorem params_mem {N : Set ZFSet.{u}} [TransitiveModel N] : ∀ i, params.{u} i ∈ N
  | 0 => par_mem 0
  | 1 => par_mem 1
  | 2 => par_mem 2
  | 3 => par_mem 3
  | 4 => par_mem 4
  | 5 => par_mem 5
  | 6 => par_mem 6
  | 7 => par_mem 7
  | 8 => par_mem 8
  | 9 => graph_mem (R := fun s t : Finset ℕ ↦ t = toggle s) (by unfold toggle; pdef)
  | i + 10 => by
    have h : STerm N fun _ ↦ {s : Finset ℕ | Pos s} := by
      unfold Pos
      pdef
    exact h.real_of (ρ := fun _ ↦ ∅) fun _ ↦ empty_mem _

/-- The condition `p` is weaker than the image of the condition `q`. -/
private def Weaker (V : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  (∀ s ∈ ρ 4, snoc (ρ 3) s ∈ ρ 1 → s ∈ ρ 12) ∧
    ∃ r ∈ V, OrderOn (envCons r (envCons (ρ 0) fun i ↦ ρ (i + 2))) ∧
      (∀ s ∈ ρ 4, snoc (ρ 2) s ∈ r ↔ snoc (ρ 2) s ∈ ρ 1) ∧
        ∀ s ∈ ρ 4, snoc (ρ 3) s ∈ r ↔ ∃ t ∈ ρ 4, ZFSet.pair s t ∈ ρ 11 ∧ snoc (ρ 3) t ∈ ρ 1

private theorem weaker_def : PureFormula Weaker.{u} := by
  have h1 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∀ s ∈ ρ 4, snoc (ρ 3) s ∈ ρ 1 → s ∈ ρ 12 :=
    .ball 4 ((PureDelta0.snoc_mem 2 4 0).imp (.mem 0 13))
  have h2 := orderOn_pure.{u}.reindex (fun | 0 => 0 | 1 => 1 | i + 2 => i + 3)
  -- The bound variable `r` comes first.
  have h3 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ s ∈ ρ 5, snoc (ρ 3) s ∈ ρ 0 ↔ snoc (ρ 3) s ∈ ρ 2 :=
    .ball 5 ((PureDelta0.snoc_mem 1 4 0).iff (.snoc_mem 3 4 0))
  have h4 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∀ s ∈ ρ 5, snoc (ρ 4) s ∈ ρ 0 ↔
      ∃ t ∈ ρ 5, ZFSet.pair s t ∈ ρ 12 ∧ snoc (ρ 4) t ∈ ρ 2 :=
    .ball 5 ((PureDelta0.snoc_mem 1 5 0).iff (.bex 6 ((PureDelta0.pair_mem 1 0 14).and
      (.snoc_mem 4 6 0))))
  refine h1.toPureFormula.and ((PureFormula.ex (h2.and (h3.and h4)).toPureFormula).of_iff
    fun V _ ρ _ ↦ exists_congr fun r ↦ and_congr_right fun _ ↦ and_congr_left' ?_)
  apply Iff.of_eq
  apply congrArg
  funext i
  rcases i with _ | _ | i <;> rfl

private theorem weaker_iff {N : Set ZFSet.{u}} [TransitiveModel N] {o' : Finset ℕ}
    (hpo : Cond p o) (hq : RealP N q) (hqo : Cond q o') :
    Weaker N (envCons (cd p) (envCons (cd q) params)) ↔ Pos o' ∧ Below' (swapPre q) p := by
  have h1 : (∀ s ∈ (ZFSet.omega : ZFSet.{u}), snoc tag s ∈ cd q → s ∈ st {s : Finset ℕ | Pos s}) ↔
      Pos o' := by
    simp only [forall_omega (α := Finset ℕ), snoc_tag_mem_cd, en_mem_st, Set.mem_ofPred_eq]
    exact ⟨fun h ↦ h _ hqo.stem, fun h s hs ↦ h.ext (hqo.ext s hs)⟩
  have h2 (r : ZFSet.{u}) : ((∀ s ∈ (ZFSet.omega : ZFSet.{u}), snoc ∅ s ∈ r ↔ snoc ∅ s ∈ cd q) ∧
      ∀ s ∈ (ZFSet.omega : ZFSet.{u}), snoc tag s ∈ r ↔ ∃ t ∈ (ZFSet.omega : ZFSet.{u}),
        ZFSet.pair s t ∈ graph (fun s t : Finset ℕ ↦ t = toggle s) ∧ snoc tag t ∈ cd q) ↔
      dp r = swapPre q := by
    simp only [forall_omega (α := Finset ℕ), exists_omega (α := Finset ℕ), snoc_tag_mem_cd,
      snoc_empty_mem_cd, mem_graph, exists_eq_left]
    rw [Pre.ext_iff, Set.ext_iff, Set.ext_iff]
    rfl
  refine (and_congr h1 (exists_congr fun r ↦ and_congr_right fun _ ↦
    and_congr (orderOn_iff (q := r) (p := cd p)) (h2 r))).trans (and_congr_right fun ho ↦ ?_)
  rw [dp_cd]
  constructor
  · rintro ⟨r, -, ⟨-, -, h⟩, hr⟩
    exact hr ▸ h
  · intro h
    refine ⟨cd (swapPre q), (realP_swapPre hq).cd, ⟨?_, ⟨⟨o, hpo⟩, rfl⟩, ?_⟩, dp_cd _⟩
    · rw [dp_cd]
      exact ⟨⟨_, cond_swapPre hqo ho⟩, rfl⟩
    · rwa [dp_cd]

/-! ### The involution -/

/-- The condition of all nodes which extend `{0, 1}`. -/
private noncomputable def zeroCond : ZFSet.{u} := cd (above {0, 1} topPre)

private theorem zeroCond_mem {N : Set ZFSet.{u}} [TransitiveModel N] :
    zeroCond.{u} ∈ (fmPoset N).P :=
  cd_mem_P (realP_top.above _) (cond_top.above (s := {0, 1}) trivial)

/-- The forcing with big families has a uniformly definable involution of the generic filters. -/
theorem exists_hasSwap_fmPoset :
    ∃ (T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (c e : ZFSet.{u}),
      (PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2)) ∧
        (∀ V : Set ZFSet.{u}, TransitiveModel V → c ∈ V ∧ e ∈ V) ∧
          ∀ N : CTM.{u}, letI := N.model; HasSwap T c e N (fmPoset N.carrier) := by
  obtain ⟨T, c, hT, hc, hTF⟩ := exists_packed weaker_def.{u} 10 params fun i hi ↦ by
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' hi
    rfl
  refine ⟨T, c, zeroCond, hT, fun V _ ↦ ⟨hc V ‹_› params_mem, trans fmP_mem
    (zeroCond_mem (N := V))⟩, fun N ↦ ?_⟩
  have := N.model
  let Q := fmPoset N.carrier
  let D : Set ZFSet.{u} := {x | ∃ p o, RealP N.carrier p ∧ Cond p o ∧ Pos o ∧ x = cd p}
  have hD {p : Pre} (h : cd.{u} p ∈ D) : RealP N.carrier p ∧ ∃ o, Cond p o ∧ Pos o := by
    obtain ⟨p', o, h1, h2, h3, h4⟩ := h
    obtain rfl := cd_injective h4
    exact ⟨h1, o, h2, h3⟩
  have hDP : ∀ x ∈ D, x ∈ Q.P := by
    rintro _ ⟨p, o, h1, h2, -, rfl⟩
    exact cd_mem_P h1 h2
  have hf {p : Pre} (h : cd.{u} p ∈ D) : cd (swapPre p) ∈ D := by
    obtain ⟨h1, o, h2, h3⟩ := hD h
    exact ⟨_, _, realP_swapPre h1, cond_swapPre h2 h3, h3.toggle, rfl⟩
  refine hasSwap_of_local hT (hc _ ‹_› params_mem) D (fun x ↦ cd (swapPre (dp x))) hDP
    (fun x hx ↦ ?_) (fun x hx y hyx ↦ ?_) (fun x hx ↦ ?_) (fun x hx y hy h ↦ ?_)
    (fun x hx y hy ↦ ?_) zeroCond_mem fun x hx hxe ↦ ?_
  · obtain ⟨p, o, h1, h2, rfl⟩ := mem_P_iff.mp hx
    obtain ⟨t, ht, a, ha, h3, -⟩ := h2.exists_longer 1
    have h4 := h2.above ht
    exact ⟨_, ⟨_, t, h1.above t, h4, ⟨a, ha, h3⟩, rfl⟩,
      (le_iff (cd_mem_P (h1.above t) h4) hx).mpr (above_le t p)⟩
  · obtain ⟨p, o, h1, h2, h3, rfl⟩ := hx
    have hy := hyx.mem_left
    obtain ⟨q, o', h1', h2', rfl⟩ := mem_P_iff.mp hy
    have h := (le_iff hy hyx.mem_right).mp hyx
    exact ⟨q, o', h1', h2', h3.ext (h2.ext _ (h.sub h2'.stem)), rfl⟩
  · obtain ⟨p, o, -, -, -, rfl⟩ := id hx
    simp only [dp_cd, swapPre_swapPre]
    exact ⟨hf hx, trivial⟩
  · obtain ⟨p, -, -, -, -, rfl⟩ := id hx
    obtain ⟨q, -, -, -, -, rfl⟩ := id hy
    simp only [dp_cd]
    exact (le_iff (hDP _ (hf hx)) (hDP _ (hf hy))).mpr
      (below_swapPre ((le_iff (hDP _ hx) (hDP _ hy)).mp h))
  · obtain ⟨p, o, h1, h2, rfl⟩ := mem_P_iff.mp hx
    obtain ⟨q, o', h1', h2', rfl⟩ := mem_P_iff.mp hy
    rw [hTF, weaker_iff h2 h1' h2']
    have hqD : cd.{u} q ∈ D ↔ Pos o' := by
      refine ⟨fun h ↦ ?_, fun h ↦ ⟨q, o', h1', h2', h, rfl⟩⟩
      obtain ⟨-, o₂, h3, h4⟩ := hD h
      exact h2'.stem_unique h3 ▸ h4
    refine (and_congr_left' hqD.symm).trans (and_congr_right fun h ↦ ?_)
    simp only [dp_cd]
    exact (le_iff (hDP _ (hf h)) hx).symm
  · obtain ⟨p, o, h1, h2, h3, rfl⟩ := id hx
    have h4 := (le_iff (hDP _ hx) zeroCond_mem).mp hxe
    have h5 : 0 ∈ o := (h4.sub h2.stem).2.1 (by simp)
    simp only [dp_cd]
    rintro ⟨r, hr, h6, h7⟩
    obtain ⟨q, o', -, h8, rfl⟩ := mem_P_iff.mp hr
    have h6 := (le_iff hr (hDP _ (hf hx))).mp h6
    have h7 := (le_iff hr zeroCond_mem).mp h7
    have h9 : 0 ∈ o' := (h7.sub h8.stem).2.1 (by simp)
    have h10 := (ext_zero h3.toggle ((cond_swapPre h2 h3).ext _ (h6.sub h8.stem))).mp h9
    exact (mem_toggle.mp h10).mp h5 rfl

/-- **The unpredictability principle in the filter Miller models without Souslin trees**, with
`𝔟, cov(ℳ) = ℵ₁` and `𝔰, 𝔡, non(ℳ) > ℵ₁`, and with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_noSouslin_filterMiller_unpredictable (power : Bool) : ∃ N : CTM.{u},
    (withoutTree power false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨T, c, e, hT, hc, hi⟩ := exists_hasSwap_fmPoset.{u}
  refine exists_unpredictable_of_hasSwap (exists_filterMiller_noTree power)
    (fun _ ↦ supplies_isPicIn) (fun _ ↦ supplies_addsUnsplit.mono fun _ _ h ↦ h.addsReal)
    (fun _ ↦ (isDetermined_of_eq fmPoset supplies_fmPoset).invariant_souslinFree) fun M ↦ ?_
  exact ⟨T, c, e, hT, (hc _ M.model).1, (hc _ M.model).2, Supplies.atLimits_alternate
    (supplies_fmPoset.mono fun N _ h ↦ h ▸ hi N)⟩

end TopologyByExample.Forcing.Unpredictable
