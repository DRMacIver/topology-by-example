/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TernaryTower
public import TopologyByExample.Theorems.TinyBundle037
import Mathlib.Tactic

/-!
# Large indecomposable continua

The spaces of the ternary tower over a well-order are continua, and no proper subcontinuum
contains both ends. Over a nonempty well-order without a last element the last space of the tower
is indecomposable, and two points whose digits differ cofinally often, by lying in the first and
the third link, are in no common proper subcontinuum.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.TernaryTower

variable {Λ : Type} [LinearOrder Λ] {β : Λ} {α : WithTop Λ}

/-! ### Retractions to the links -/

/-- Whether the link `e` goes to the end `b` under the retraction to the link `d`. -/
private def isb (d e : Fin 3) : Bool := e ≠ d && (d = 0 || (d = 1 && e = 0))

private theorem isb_A : ∀ d i j : Fin 3, eA i = eA j → isb d i = isb d j := by decide

private theorem isb_B : ∀ d i j : Fin 3, eB i = eB j →
    (i = d ∨ isb d i = true) = (j = d ∨ isb d j = true) := by decide

/-- The end to which the link `e` is retracted by the retraction to the link `d`. -/
private def cst (d e : Fin 3) : Cube Λ := if isb d e then b else a

private noncomputable def retC (β : Λ) (d : Fin 3) (x : Cube Λ) : Tower (β : WithTop Λ) :=
  if x.2 β = d then mk _ x else mk _ (cst d (x.2 β))

private theorem retC_eq (h : Succ β α) (d : Fin 3) {x y : Cube Λ} (hxy : Rel α x y) :
    retC β d x = retC β d y := by
  have h0 : mk (β : WithTop Λ) x = mk (β : WithTop Λ) y := Quotient.sound (Rel.mono h.le hxy)
  have hA (z : Cube Λ) (hz : IsA z β) : mk (β : WithTop Λ) z = mk (β : WithTop Λ) a :=
    Quotient.sound ⟨hz.1, fun γ hγ ↦ Or.inl (hz.2 γ (WithTop.coe_lt_coe.1 hγ))⟩
  have hB (z : Cube Λ) (hz : IsB z β) : mk (β : WithTop Λ) z = mk (β : WithTop Λ) b :=
    Quotient.sound ⟨hz.1, fun γ hγ ↦ Or.inl (hz.2 γ (WithTop.coe_lt_coe.1 hγ))⟩
  unfold retC
  rcases hxy.2 β ((h β).2 le_rfl) with e | ⟨hx, hy, e⟩ | ⟨hx, hy, e⟩
  · rw [e, h0]
  · have hv (i : Fin 3) (hi : isb d i = isb d (x.2 β)) :
        (if i = d then mk (β : WithTop Λ) a else mk (β : WithTop Λ) (cst d i)) =
          if isb d (x.2 β) then mk (β : WithTop Λ) b else mk (β : WithTop Λ) a := by
      by_cases h : i = d
      · have : isb d i = false := by simp [isb, h]
        rw [ite_eq_left h, ← hi, this]; rfl
      · rw [ite_eq_right h, ← hi]; unfold cst; split_ifs <;> rfl
    rw [hA x hx, hA y hy, hv _ rfl, hv _ (isb_A _ _ _ e.symm)]
  · have hv (i : Fin 3) (hi : (i = d ∨ isb d i = true) = (x.2 β = d ∨ isb d (x.2 β) = true)) :
        (if i = d then mk (β : WithTop Λ) b else mk (β : WithTop Λ) (cst d i)) =
          if x.2 β = d ∨ isb d (x.2 β) = true then mk (β : WithTop Λ) b
            else mk (β : WithTop Λ) a := by
      simp only [← hi]
      by_cases h : i = d
      · rw [ite_eq_left h, ite_eq_left (Or.inl h)]
      · rw [ite_eq_right h]; unfold cst
        by_cases h' : isb d i = true
        · rw [ite_eq_left h', ite_eq_left (Or.inr h')]
        · rw [ite_eq_right h', ite_eq_right (not_or.2 ⟨h, h'⟩)]
    rw [hB x hx, hB y hy, hv _ rfl, hv _ (isb_B _ _ _ e.symm)]

/-- The retraction to the link `d`. -/
private noncomputable def ret (h : Succ β α) (d : Fin 3) : Tower α → Tower (β : WithTop Λ) :=
  Quotient.lift (retC β d) fun _ _ hxy ↦ retC_eq h d hxy

private theorem continuous_ret (h : Succ β α) (d : Fin 3) : Continuous (ret h d) := by
  have hd : Continuous fun x : Cube Λ ↦ x.2 β := (continuous_apply β).comp continuous_snd
  refine Continuous.quotient_lift ?_ _
  refine Continuous.if (fun x hx ↦ ?_) (continuous_mk _)
    ((continuous_of_discreteTopology (f := fun e ↦ mk (β : WithTop Λ) (cst d e))).comp hd)
  have hcl : IsClopen {x : Cube Λ | x.2 β = d} :=
    (isClopen_discrete ({d} : Set (Fin 3))).preimage hd
  rw [hcl.frontier_eq] at hx
  exact absurd hx (notMem_empty _)

private theorem ret_sec (h : Succ β α) (d : Fin 3) (z : Tower (β : WithTop Λ)) :
    ret h d (sec h d z) = z := by
  obtain ⟨x, rfl⟩ := Quotient.exists_rep z
  change retC β d (up β d x) = _
  unfold retC
  rw [ite_eq_left (up_self β d x)]
  exact Quotient.sound (rel_up β d x)

private theorem ret_sec_ne (h : Succ β α) {d e : Fin 3} (hde : e ≠ d)
    (z : Tower (β : WithTop Λ)) : ret h d (sec h e z) = mk (β : WithTop Λ) a ∨
      ret h d (sec h e z) = mk (β : WithTop Λ) b := by
  obtain ⟨x, rfl⟩ := Quotient.exists_rep z
  change retC β d (up β e x) = _ ∨ retC β d (up β e x) = _
  unfold retC
  rw [ite_eq_right (by rwa [up_self])]
  unfold cst
  split_ifs <;> simp

/-! ### Subcontinua containing both ends -/

/-- No proper subcontinuum contains both ends. -/
@[expose] public def Full (α : WithTop Λ) : Prop :=
  ∀ M : Set (Tower α), IsClosed M → IsPreconnected M → mk α a ∈ M → mk α b ∈ M → M = univ

private theorem link (h : Succ β α) (hf : Full (β : WithTop Λ)) {M : Set (Tower α)}
    (hM : IsClosed M) (hMc : IsPreconnected M) {d : Fin 3}
    (h1 : sec h d (mk (β : WithTop Λ) a) ∈ M) (h2 : sec h d (mk (β : WithTop Λ) b) ∈ M)
    (z : Tower (β : WithTop Λ)) : sec h d z ∈ M := by
  have himg := hf (ret h d '' M) (hM.isCompact.image (continuous_ret h d)).isClosed
    (hMc.image _ (continuous_ret h d).continuousOn) ⟨_, h1, ret_sec h d _⟩ ⟨_, h2, ret_sec h d _⟩
  obtain ⟨m, hm, hmz⟩ : z ∈ ret h d '' M := himg ▸ mem_univ z
  obtain ⟨e, w, rfl⟩ := exists_sec h m
  by_cases hed : e = d
  · subst hed
    rw [ret_sec] at hmz
    rwa [← hmz]
  · rcases ret_sec_ne h hed w with h' | h' <;> rw [hmz] at h' <;> rwa [h']

/-- A subcontinuum containing both ends of one link projects onto the previous space. -/
public theorem pr_eq_univ (h : Succ β α) (hf : Full (β : WithTop Λ)) {M : Set (Tower α)}
    (hM : IsClosed M) (hMc : IsPreconnected M) {d : Fin 3}
    (h1 : sec h d (mk (β : WithTop Λ) a) ∈ M) (h2 : sec h d (mk (β : WithTop Λ) b) ∈ M) :
    pr h.le '' M = univ :=
  eq_univ_of_forall fun z ↦ ⟨_, link h hf hM hMc h1 h2 z, pr_sec h d z⟩

private theorem isClosed_range_sec (h : Succ β α) (d : Fin 3) : IsClosed (range (sec h d)) :=
  (isCompact_range (continuous_sec h d)).isClosed

private theorem range_union (h : Succ β α) :
    range (sec h 0) ∪ (range (sec h 1) ∪ range (sec h 2)) = univ := by
  refine eq_univ_of_forall fun z ↦ ?_
  obtain ⟨d, w, rfl⟩ := exists_sec h z
  fin_cases d
  · exact Or.inl ⟨w, rfl⟩
  · exact Or.inr (Or.inl ⟨w, rfl⟩)
  · exact Or.inr (Or.inr ⟨w, rfl⟩)

/-- A connected set which meets the first link and another one contains their joint. -/
public theorem cut_b (h : Succ β α) {M : Set (Tower α)} (hMc : IsPreconnected M) {e : Fin 3}
    {z w : Tower (β : WithTop Λ)} (hz : sec h 0 z ∈ M) (hw : sec h e w ∈ M) (he : e ≠ 0) :
    sec h 0 (mk (β : WithTop Λ) b) ∈ M := by
  have hwU : sec h e w ∈ range (sec h 1) ∪ range (sec h 2) := by
    fin_cases e
    · exact absurd rfl he
    · exact Or.inl ⟨w, rfl⟩
    · exact Or.inr ⟨w, rfl⟩
  obtain ⟨m, hm, ⟨z', rfl⟩, hm'⟩ := isPreconnected_closed_iff.1 hMc _ _ (isClosed_range_sec h 0)
    ((isClosed_range_sec h 1).union (isClosed_range_sec h 2))
    ((subset_univ _).trans (range_union h).ge) ⟨_, hz, z, rfl⟩ ⟨_, hw, hwU⟩
  rcases hm' with ⟨w', hw'⟩ | ⟨w', hw'⟩ <;>
  · obtain ⟨-, h' | ⟨-, h'⟩ | ⟨h', -⟩⟩ := common h hw'.symm
    · exact absurd h' (by decide)
    · exact absurd h' (by decide)
    · rwa [h'] at hm

/-- A connected set which meets the third link and another one contains their joint. -/
public theorem cut_a (h : Succ β α) {M : Set (Tower α)} (hMc : IsPreconnected M) {e : Fin 3}
    {z w : Tower (β : WithTop Λ)} (hz : sec h 2 z ∈ M) (hw : sec h e w ∈ M) (he : e ≠ 2) :
    sec h 2 (mk (β : WithTop Λ) a) ∈ M := by
  have hwU : sec h e w ∈ range (sec h 0) ∪ range (sec h 1) := by
    fin_cases e
    · exact Or.inl ⟨w, rfl⟩
    · exact Or.inr ⟨w, rfl⟩
    · exact absurd rfl he
  obtain ⟨m, hm, ⟨z', rfl⟩, hm'⟩ := isPreconnected_closed_iff.1 hMc _ _ (isClosed_range_sec h 2)
    ((isClosed_range_sec h 0).union (isClosed_range_sec h 1))
    ((subset_univ _).trans (by
      rw [union_comm, union_assoc]; exact (range_union h).ge)) ⟨_, hz, z, rfl⟩ ⟨_, hw, hwU⟩
  rcases hm' with ⟨w', hw'⟩ | ⟨w', hw'⟩ <;>
  · obtain ⟨-, h' | ⟨h', -⟩ | ⟨-, h'⟩⟩ := common h hw'.symm
    · exact absurd h' (by decide)
    · rwa [h'] at hm
    · exact absurd h' (by decide)

/-- A subcontinuum which meets the first and the third link projects onto the previous space. -/
public theorem pr_eq_univ_of_meets (h : Succ β α) (hf : Full (β : WithTop Λ)) {M : Set (Tower α)}
    (hM : IsClosed M) (hMc : IsPreconnected M) {z w : Tower (β : WithTop Λ)}
    (hz : sec h 0 z ∈ M) (hw : sec h 2 w ∈ M) : pr h.le '' M = univ := by
  have h1 := cut_b h hMc hz hw (by decide)
  have h2 := cut_a h hMc hw hz (by decide)
  rw [joint_b] at h1
  rw [← joint_a] at h2
  exact pr_eq_univ h hf hM hMc h2 h1

private theorem full_succ (h : Succ β α) (hf : Full (β : WithTop Λ)) : Full α := by
  intro M hM hMc ha hb
  rw [← sec_a h] at ha
  rw [← sec_b h] at hb
  have h1 := cut_b h hMc ha hb (by decide)
  have h2 := cut_a h hMc hb ha (by decide)
  refine eq_univ_of_forall fun z ↦ ?_
  obtain ⟨d, w, rfl⟩ := exists_sec h z
  fin_cases d
  · exact link h hf hM hMc ha h1 w
  · exact link h hf hM hMc (joint_a h ▸ h2) (joint_b h ▸ h1) w
  · exact link h hf hM hMc h2 hb w

/-! ### Limit stages -/

/-- The stage `α` is a limit. -/
@[expose] public def Lim (α : WithTop Λ) : Prop :=
  (∃ β : Λ, (β : WithTop Λ) < α) ∧
    ∀ β : Λ, (β : WithTop Λ) < α → ∃ γ : Λ, β < γ ∧ (γ : WithTop Λ) < α

/-- Closed sets at a limit stage whose projections always meet have a common point. -/
public theorem Lim.inter_nonempty (hα : Lim α) {P Q : Set (Tower α)} (hP : IsClosed P)
    (hQ : IsClosed Q) (h : ∀ (β : Λ) (hβ : (β : WithTop Λ) < α),
      ∃ p ∈ P, ∃ q ∈ Q, pr hβ.le p = pr hβ.le q) : (P ∩ Q).Nonempty := by
  let ι := {β : Λ // (β : WithTop Λ) < α}
  let F (β : ι) : Set (Cube Λ × Cube Λ) :=
    {p | mk α p.1 ∈ P ∧ mk α p.2 ∈ Q ∧ Rel (β.val : WithTop Λ) p.1 p.2}
  have hF (β : ι) : IsClosed (F β) :=
    (hP.preimage ((continuous_mk α).comp continuous_fst)).inter
      ((hQ.preimage ((continuous_mk α).comp continuous_snd)).inter (isClosed_rel _))
  have hFn (β : ι) : (F β).Nonempty := by
    obtain ⟨p, hp, q, hq, hpq⟩ := h β.val β.property
    obtain ⟨x, rfl⟩ := Quotient.exists_rep p
    obtain ⟨y, rfl⟩ := Quotient.exists_rep q
    exact ⟨(x, y), hp, hq, Quotient.exact hpq⟩
  have hFm {β γ : ι} (h : β.val ≤ γ.val) : F γ ⊆ F β := fun p hp ↦
    ⟨hp.1, hp.2.1, hp.2.2.mono (WithTop.coe_le_coe.2 h)⟩
  obtain ⟨β₀, hβ₀⟩ := hα.1
  have : Nonempty ι := ⟨⟨β₀, hβ₀⟩⟩
  obtain ⟨⟨x, y⟩, hxy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed F
    (fun β γ ↦ (le_total β.val γ.val).elim (fun h ↦ ⟨γ, hFm h, Subset.rfl⟩)
      fun h ↦ ⟨β, Subset.rfl, hFm h⟩) hFn (fun β ↦ (hF β).isCompact) hF
  have hxy := mem_iInter.1 hxy
  have hrel : Rel α x y := ⟨(hxy ⟨β₀, hβ₀⟩).2.2.1, fun β hβ ↦ by
    obtain ⟨γ, hγ, hγα⟩ := hα.2 β hβ
    exact (hxy ⟨γ, hγα⟩).2.2.2 β (WithTop.coe_lt_coe.2 hγ)⟩
  refine ⟨mk α x, (hxy ⟨β₀, hβ₀⟩).1, ?_⟩
  rw [mk_eq_iff.2 hrel]; exact (hxy ⟨β₀, hβ₀⟩).2.1

/-- A closed set at a limit stage is everything if its projections are onto cofinally often. -/
public theorem Lim.eq_univ (hα : Lim α) {M : Set (Tower α)} (hM : IsClosed M)
    (h : ∀ β : Λ, (β : WithTop Λ) < α → ∃ (γ : Λ) (hγ : (γ : WithTop Λ) < α), β ≤ γ ∧
      pr hγ.le '' M = univ) : M = univ := by
  refine eq_univ_of_forall fun z ↦ ?_
  obtain ⟨w, hw, rfl⟩ := hα.inter_nonempty hM (isClosed_singleton (x := z)) fun β hβ ↦ by
    obtain ⟨γ, hγ, hβγ, hu⟩ := h β hβ
    obtain ⟨m, hm, hmz⟩ : pr hγ.le z ∈ pr hγ.le '' M := hu ▸ mem_univ _
    refine ⟨m, hm, z, rfl, ?_⟩
    obtain ⟨x, rfl⟩ := Quotient.exists_rep m
    obtain ⟨y, rfl⟩ := Quotient.exists_rep z
    exact Quotient.sound (Rel.mono (WithTop.coe_le_coe.2 hβγ) (Quotient.exact hmz))
  exact hw

private theorem cases_stage (α : WithTop Λ) :
    (∀ β : Λ, ¬ (β : WithTop Λ) < α) ∨ (∃ β : Λ, Succ β α) ∨ Lim α := by
  by_cases h0 : ∃ β : Λ, (β : WithTop Λ) < α
  · by_cases h1 : ∀ β : Λ, (β : WithTop Λ) < α → ∃ γ : Λ, β < γ ∧ (γ : WithTop Λ) < α
    · exact Or.inr (Or.inr ⟨h0, h1⟩)
    · push Not at h1
      obtain ⟨β, hβ, h1⟩ := h1
      exact Or.inr (Or.inl ⟨β, fun γ ↦ ⟨fun hγ ↦ not_lt.1 fun h ↦ (h1 γ h).not_gt hγ,
        fun hγ ↦ (WithTop.coe_le_coe.2 hγ).trans_lt hβ⟩⟩)
  · push Not at h0
    exact Or.inl fun β ↦ (h0 β).not_gt

/-- No proper subcontinuum of a space of the tower contains both ends. -/
public theorem full [WellFoundedLT Λ] (α : WithTop Λ) : Full α := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    rcases cases_stage α with h0 | ⟨β, h⟩ | h
    · intro M hM hMc ha hb
      let t : Tower α → unitInterval := Quotient.lift Prod.fst fun _ _ h ↦ h.1
      have ht : Continuous t := continuous_fst.quotient_lift _
      have hord := (hMc.image t ht.continuousOn).ordConnected
      refine eq_univ_of_forall fun z ↦ ?_
      obtain ⟨m, hm, hmz⟩ : t z ∈ t '' M := hord.out ⟨_, ha, rfl⟩ ⟨_, hb, rfl⟩
        ⟨unitInterval.nonneg', unitInterval.le_one'⟩
      obtain ⟨x, rfl⟩ := Quotient.exists_rep m
      obtain ⟨y, rfl⟩ := Quotient.exists_rep z
      have : mk α x = mk α y := mk_eq_iff.2 ⟨hmz, fun β hβ ↦ absurd hβ (h0 β)⟩
      change mk α y ∈ M
      rw [← this]; exact hm
    · exact full_succ h (ih β ((h β).2 le_rfl))
    · intro M hM hMc ha hb
      refine h.eq_univ hM fun β hβ ↦ ⟨β, hβ, le_rfl, ih β hβ _
        (hM.isCompact.image (continuous_pr _)).isClosed (hMc.image _ (continuous_pr _).continuousOn)
        ⟨_, ha, rfl⟩ ⟨_, hb, rfl⟩⟩

/-- The spaces of the tower are connected. -/
public theorem preconnectedSpace [WellFoundedLT Λ] (α : WithTop Λ) :
    PreconnectedSpace (Tower α) := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    rcases cases_stage α with h0 | ⟨β, h⟩ | h
    · refine ⟨?_⟩
      have hc : Continuous fun t : unitInterval ↦ mk α (t, fun _ ↦ 0) :=
        (continuous_mk α).comp (continuous_id.prodMk continuous_const)
      have := isPreconnected_range hc
      rwa [range_eq_univ.2 fun z ↦ ?_] at this
      obtain ⟨x, rfl⟩ := Quotient.exists_rep z
      exact ⟨x.1, mk_eq_iff.2 ⟨rfl, fun β hβ ↦ absurd hβ (h0 β)⟩⟩
    · have := ih β ((h β).2 le_rfl)
      refine ⟨?_⟩
      rw [← range_union h]
      refine IsPreconnected.union (sec h 0 (mk (β : WithTop Λ) b)) ⟨_, rfl⟩
        (Or.inl ⟨_, (joint_b h).symm⟩) (isPreconnected_range (continuous_sec h 0)) ?_
      exact IsPreconnected.union (sec h 1 (mk (β : WithTop Λ) a)) ⟨_, rfl⟩
        ⟨_, (joint_a h).symm⟩ (isPreconnected_range (continuous_sec h 1))
        (isPreconnected_range (continuous_sec h 2))
    · refine ⟨isPreconnected_closed_iff.2 fun P Q hP hQ hPQ hPn hQn ↦ ?_⟩
      rw [univ_inter] at hPn hQn ⊢
      refine h.inter_nonempty hP hQ fun β hβ ↦ ?_
      have := ih β hβ
      have hcov : (univ : Set (Tower (β : WithTop Λ))) ⊆ pr hβ.le '' P ∪ pr hβ.le '' Q := by
        rintro z -
        obtain ⟨x, rfl⟩ := Quotient.exists_rep z
        exact (hPQ (mem_univ (mk α x))).imp (fun h ↦ ⟨_, h, rfl⟩) fun h ↦ ⟨_, h, rfl⟩
      obtain ⟨_, -, ⟨p, hp, rfl⟩, ⟨q, hq, hpq⟩⟩ := isPreconnected_closed_iff.1
        (isPreconnected_univ (α := Tower (β : WithTop Λ))) _ _
        (hP.isCompact.image (continuous_pr hβ.le)).isClosed
        (hQ.isCompact.image (continuous_pr hβ.le)).isClosed hcov
        (by rw [univ_inter]; exact hPn.image _) (by rw [univ_inter]; exact hQn.image _)
      exact ⟨p, hp, q, hq, hpq.symm⟩

/-! ### The last space over a well-order without a last element -/

variable [WellFoundedLT Λ] [NoMaxOrder Λ]

private theorem exists_succ (β : Λ) : ∃ γ : Λ, Succ β (γ : WithTop Λ) := by
  obtain ⟨γ₀, hγ₀⟩ := exists_gt β
  let S : Set Λ := Ioi β
  refine ⟨wellFounded_lt.min S ⟨γ₀, hγ₀⟩, fun δ ↦ ?_⟩
  rw [WithTop.coe_lt_coe]
  constructor
  · exact fun h ↦ not_lt.1 fun h' ↦ wellFounded_lt.not_lt_min S h' h
  · exact fun h ↦ h.trans_lt (wellFounded_lt.min_mem S ⟨γ₀, hγ₀⟩)

omit [WellFoundedLT Λ] in
private theorem lim_top [Nonempty Λ] : Lim (⊤ : WithTop Λ) :=
  ⟨⟨Classical.arbitrary Λ, WithTop.coe_lt_top _⟩, fun β _ ↦
    (exists_gt β).imp fun _ h ↦ ⟨h, WithTop.coe_lt_top _⟩⟩

/-- The last space of the tower is indecomposable. -/
public theorem indecomposableSpace [Nonempty Λ] : IndecomposableSpace (Tower (⊤ : WithTop Λ)) := by
  intro A B hA hAc hB hBc hAB
  by_contra! hne
  have hproper {M : Set (Tower (⊤ : WithTop Λ))} (hM : IsClosed M) (hMu : M ≠ univ) :
      ∃ β : Λ, ∀ γ : Λ, β ≤ γ → pr (WithTop.coe_lt_top γ).le '' M ≠ univ := by
    by_contra! h
    refine hMu (lim_top.eq_univ hM fun β _ ↦ ?_)
    obtain ⟨γ, h1, h2⟩ := h β
    exact ⟨γ, WithTop.coe_lt_top _, h1, h2⟩
  obtain ⟨β₁, h1⟩ := hproper hA.isClosed hne.1
  obtain ⟨β₂, h2⟩ := hproper hB.isClosed hne.2
  let β := max β₁ β₂
  obtain ⟨γ, h⟩ := exists_succ β
  let A' : Set (Tower (γ : WithTop Λ)) := pr (WithTop.coe_lt_top γ).le '' A
  let B' : Set (Tower (γ : WithTop Λ)) := pr (WithTop.coe_lt_top γ).le '' B
  have hcomp (M : Set (Tower (⊤ : WithTop Λ))) :
      pr h.le '' (pr (WithTop.coe_lt_top γ).le '' M) = pr (WithTop.coe_lt_top β).le '' M := by
    rw [image_image]
    refine image_congr fun z _ ↦ ?_
    obtain ⟨x, rfl⟩ := Quotient.exists_rep z
    rfl
  have hbad {M : Set (Tower (⊤ : WithTop Λ))} (hM : IsCompact M) (hMc : IsPreconnected M)
      (hMu : pr (WithTop.coe_lt_top β).le '' M ≠ univ) {d : Fin 3}
      (ha : sec h d (mk (β : WithTop Λ) a) ∈ pr (WithTop.coe_lt_top γ).le '' M)
      (hb : sec h d (mk (β : WithTop Λ) b) ∈ pr (WithTop.coe_lt_top γ).le '' M) : False := by
    refine hMu ?_
    rw [← hcomp]
    exact pr_eq_univ h (full _) (hM.image (continuous_pr _)).isClosed
      (hMc.image _ (continuous_pr _).continuousOn) ha hb
  have hbad' {M : Set (Tower (⊤ : WithTop Λ))} (hM : IsCompact M) (hMc : IsPreconnected M)
      (hMu : pr (WithTop.coe_lt_top β).le '' M ≠ univ)
      (ha : sec h 0 (mk (β : WithTop Λ) a) ∈ pr (WithTop.coe_lt_top γ).le '' M)
      (hb : sec h 1 (mk (β : WithTop Λ) a) ∈ pr (WithTop.coe_lt_top γ).le '' M) : False :=
    hbad hM hMc hMu ha (cut_b h (hMc.image _ (continuous_pr _).continuousOn) ha hb (by decide))
  have hcov (z : Tower (γ : WithTop Λ)) : z ∈ A' ∨ z ∈ B' := by
    obtain ⟨x, rfl⟩ := Quotient.exists_rep z
    have : mk ⊤ x ∈ A ∪ B := hAB ▸ mem_univ _
    exact this.imp (fun h ↦ ⟨_, h, rfl⟩) fun h ↦ ⟨_, h, rfl⟩
  have hA' := h1 β (le_max_left _ _)
  have hB' := h2 β (le_max_right _ _)
  rcases hcov (sec h 0 (mk (β : WithTop Λ) a)) with p | p <;>
    rcases hcov (sec h 1 (mk (β : WithTop Λ) b)) with q | q <;>
    rcases hcov (sec h 1 (mk (β : WithTop Λ) a)) with r | r
  · exact hbad hA hAc hA' r q
  · exact hbad hA hAc hA' p (joint_b h ▸ q)
  · exact hbad' hA hAc hA' p r
  · exact hbad hB hBc hB' r q
  · exact hbad hA hAc hA' r q
  · exact hbad' hB hBc hB' p r
  · exact hbad hB hBc hB' p (joint_b h ▸ q)
  · exact hbad hB hBc hB' r q

/-- The point in the middle of the interval with digits `0` and `2` given by `σ`. -/
@[expose] public noncomputable def pt (σ : Λ → Bool) : Tower (⊤ : WithTop Λ) :=
  mk ⊤ (⟨1 / 2, by norm_num, by norm_num⟩, fun β ↦ if σ β then 2 else 0)

/-- Two points whose digits differ cofinally often lie in no common proper subcontinuum. -/
public theorem eq_univ_of_pt_mem [Nonempty Λ] {σ τ : Λ → Bool} (hd : ∀ β, ∃ γ ≥ β, σ γ ≠ τ γ)
    {M : Set (Tower (⊤ : WithTop Λ))} (hM : IsClosed M) (hMc : IsPreconnected M)
    (hσ : pt σ ∈ M) (hτ : pt τ ∈ M) : M = univ := by
  refine lim_top.eq_univ hM fun β _ ↦ ?_
  obtain ⟨γ, hγ, hne⟩ := hd β
  refine ⟨γ, WithTop.coe_lt_top _, hγ, ?_⟩
  obtain ⟨δ, h⟩ := exists_succ γ
  have hcomp : pr (WithTop.coe_lt_top γ).le '' M =
      pr h.le '' (pr (WithTop.coe_lt_top δ).le '' M) := by
    rw [image_image]
    refine image_congr fun z _ ↦ ?_
    obtain ⟨x, rfl⟩ := Quotient.exists_rep z
    rfl
  have hM' := (hM.isCompact.image (continuous_pr (WithTop.coe_lt_top δ).le)).isClosed
  have hMc' := hMc.image _ (continuous_pr (WithTop.coe_lt_top δ).le).continuousOn
  have hdig {ρ : Λ → Bool} (hρ : pt ρ ∈ M) : ∃ z, sec h (if ρ γ then 2 else 0) z ∈
      pr (WithTop.coe_lt_top δ).le '' M := by
    refine ⟨mk (γ : WithTop Λ) (⟨1 / 2, by norm_num, by norm_num⟩, fun β ↦ if ρ β then 2 else 0),
      _, hρ, ?_⟩
    rw [sec_mk]
    exact congrArg (mk _) (up_digit γ _).symm
  obtain ⟨z, hz⟩ := hdig hσ
  obtain ⟨w, hw⟩ := hdig hτ
  rw [hcomp]
  cases hs : σ γ <;> cases ht : τ γ <;> rw [hs] at hz <;> rw [ht] at hw
  · exact absurd (hs.trans ht.symm) hne
  · exact pr_eq_univ_of_meets h (full _) hM' hMc' hz hw
  · exact pr_eq_univ_of_meets h (full _) hM' hMc' hw hz
  · exact absurd (hs.trans ht.symm) hne

end TopologyByExample.OpenProblems.Resolved.TernaryTower
