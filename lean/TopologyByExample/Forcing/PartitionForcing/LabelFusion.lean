/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.LimitFusion
public import TopologyByExample.Forcing.PPoint.LimitCompare
import TopologyByExample.Forcing.PPoint.LimitPairs

/-!
# Labelled fusion at limits of countable support iterations

Let `N` be a countable elementary submodel and let `w` be a sequence of stages cofinal in `N ∩ β`.
Suppose that a requirement `J i` is given for each natural number `i`, and that in the generic
extension at stage `w i` each condition of `N` satisfying `J i` and compatible with the generic
filter has an extension of the same kind in `N` satisfying `J (i + 1)`. Then below any condition
of `N` satisfying `J 0` there is an `N`-generic condition below which every `J i` holds densely
for conditions of `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelFusion

open PPointLimit PPointLimit.Setup TransitiveModel

variable {M : CTM.{u}} {κ β θ N w : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ}

/-- A countable elementary submodel with an increasing sequence of its stages below `β`. -/
structure Route (S : CSIterSpec M κ) {β : ZFSet.{u}} (hβ : β ∈ insert κ κ)
    (θ N w : ZFSet.{u}) : Prop where
  proper : CSIterAllProper M S
  model : Model M.carrier θ N
  power : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ
  carrier : (P S hβ).P ∈ N
  order : (P S hβ).le ∈ N
  mem : w ∈ M.carrier
  func : ZFSet.IsFunc ZFSet.omega (N ∩ β) w
  inc : ∀ i : ℕ, stage w i ∈ stage w (i+1)
  cof : ∀ γ ∈ N, γ ∈ β → ∃ i : ℕ, γ ∈ stage w i

namespace Route

/-- The stages of a route belong to the submodel and lie below `β`. -/
theorem info (H : Route S hβ θ N w) (i : ℕ) : stage w i ∈ N ∧ stage w i ∈ β :=
  ZFSet.mem_inter.mp (apply_mem_codomain H.func (zfNat_mem_omega i))

/-- The stages of a route are stages of the iteration. -/
theorem index (H : Route S hβ θ N w) (i : ℕ) : stage w i ∈ insert κ κ :=
  ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hβ (H.info i).2)

/-- The stages of a route are subsets of `β`. -/
theorem sub (H : Route S hβ θ N w) (i : ℕ) : stage w i ⊆ β :=
  (csIter_isOrdinal S hβ).isTransitive _ (H.info i).2

/-- The stages of a route increase. -/
theorem grow (H : Route S hβ θ N w) (i : ℕ) : stage w i ⊆ stage w (i+1) :=
  ((csIter_isOrdinal S hβ).mem (H.info (i+1)).2).isTransitive _ (H.inc i)

/-- The route sends `i` to its `i`-th stage. -/
theorem entry (H : Route S hβ θ N w) (i : ℕ) : ZFSet.pair (zfNat i) (stage w i) ∈ w :=
  pair_apply_mem (isFunction_of_isFunc H.func) ((dom_eq_of_isFunc H.func).symm ▸ zfNat_mem_omega i)

/-- A route gives an increasing sequence of prefixes. -/
theorem sequence (H : Route S hβ θ N w) : PrefixSequence S hβ θ N w :=
  ⟨H.model, H.index, H.sub, H.grow, H.cof⟩

/-- Over a limit stage, a submodel containing the poset and an earlier stage `d` has a route
starting at `d`. -/
theorem exists_route_from (hp : CSIterAllProper M S) {d : ZFSet.{u}} (hdβ : d ∈ β)
    (hl : ∀ k ∈ β, insert k k ∈ β) (hm : Model M.carrier θ N) (hdN : d ∈ N)
    (hpow : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ)
    (hP : (P S hβ).P ∈ N) (hL : (P S hβ).le ∈ N) :
    ∃ w, Route S hβ θ N w ∧ stage w 0 = d := by
  obtain ⟨w, hw, hwf, h0, hi, hc⟩ := csIter_limit_cofinal_seq hm.mem hm.regular hm.omega hm.elem
    (csIter_mem_M S hβ) (csIter_isOrdinal S hβ) hl hdβ hdN
  exact ⟨w, ⟨hp, hm, hpow, hP, hL, hw, hwf, hi, hc⟩, h0⟩

/-- Over a nonempty limit ordinal, a submodel containing the poset has a route. -/
theorem exists_route (hp : CSIterAllProper M S) (hne : β ≠ ∅) (hl : ∀ k ∈ β, insert k k ∈ β)
    (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ)
    (hP : (P S hβ).P ∈ N) (hL : (P S hβ).le ∈ N) : ∃ w, Route S hβ θ N w := by
  have h0 : (∅ : ZFSet.{u}) ∈ β := by
    rcases (csIter_isOrdinal S hβ).mem_trichotomous ZFSet.isOrdinal_empty with h | h | h
    · exact (ZFSet.notMem_empty _ h).elim
    · exact (hne h).elim
    · exact h
  obtain ⟨w, hw, -⟩ := exists_route_from hp h0 hl hm
    (elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hP⟩) hpow hP hL
  exact ⟨w, hw⟩

end Route

/-- All labels satisfy the `i`-th requirement. -/
def Recorded (Q E i F : ZFSet.{u}) : Prop :=
  ∀ a ∈ Q, ∀ s ∈ Q, ZFSet.pair a s ∈ F → ZFSet.pair i s ∈ E

/-- The transition to the next stage, with its requirement. -/
def Step (S : CSIterSpec M κ) {β : ZFSet.{u}} (hβ : β ∈ insert κ κ)
    (E N w n q F q' F' : ZFSet.{u}) : Prop :=
  Advance S hβ ∅ ∅ N ∅ w n q F q' F' ∧ Recorded (P S hβ).P E (insert n n) F'

private theorem def_step (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) {E : ZFSet.{u}}
    (hE : E ∈ M.carrier) (hn : N ∈ M.carrier) (hw : w ∈ M.carrier) :
    DefinablePred M.carrier (fun ρ ↦ Step S hβ E N w (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have ht := M.model.trans
  have hne := nonempty (M := M.carrier)
  have h0 := empty_mem M.carrier
  have h := (Delta0Pred.ball_const ht (P S hβ).P_mem (Delta0Pred.ball_const ht (P S hβ).P_mem
    ((Delta0Pred.pair_mem ht hne 1 0 7).imp
      (Delta0Pred.pair_mem_const ht hne hE 2 0)))).toDefinable
  refine ((def_advance S hβ h0 h0 hn h0 hw).and (DefinablePred.ex
    ((Delta0Pred.isSucc ht hne 1 0).toDefinable.and h))).of_iff fun ρ hρ ↦
      and_congr Iff.rfl ?_
  simp only [envCons_zero, envCons_succ, Recorded]
  exact ⟨fun ⟨_, _, rfl, h⟩ ↦ h, fun h ↦ ⟨_, insert_mem (hρ 0) (hρ 0), rfl, h⟩⟩

variable {J : ZFSet.{u} → ZFSet.{u} → Prop} {p q₀ : ZFSet.{u}}

/-- The hypothesis on the requirements: they can be extended over every generic filter which
contains an `N`-generic condition. -/
def Extends (H : Route S hβ θ N w) (J : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ (i : ℕ) (G : Set ZFSet.{u}), IsGeneric (P S (H.index i)) G →
    ∀ q ∈ G, IsNGenericIn M.carrier (P S (H.index i)) N q →
    ∀ r ∈ N, r ∈ (P S hβ).P → restrict r (stage w i) ∈ G → J (zfNat i) r →
    ∃ s ∈ N, (P S hβ).Le s r ∧ restrict s (stage w i) ∈ G ∧ J (zfNat (i+1)) s

section Run

variable (H : Route S hβ θ N w) {E F q q' F' : ZFSet.{u}}
  (hEJ : ∀ (i : ℕ) (s : ZFSet.{u}), ZFSet.pair (zfNat i) s ∈ E ↔ s ∈ N ∧ J (zfNat i) s)

include hEJ

private theorem exists_step (hJ : Definable2 M.carrier J)
    (hext : Extends H J) (i : ℕ)
    (hq : IsNGenericIn M.carrier (P S (H.index i)) N q) (hf : F ∈ Pool S hβ)
    (hv : Valid (P S hβ) ∅ ∅ N ∅ (stage w i) (zfNat i) q F)
    (hr : Recorded (P S hβ).P E (zfNat i) F) :
    ∃ q' ∈ (P S hβ).P, ∃ F' ∈ Pool S hβ, Step S hβ E N w (zfNat i) q F q' F' := by
  have ht := M.model.trans
  have h0 := empty_mem M.carrier
  have hi1 := ht omega_mem (zfNat_mem_omega (i+1))
  let N' := ZFSet.sep (fun s ↦ J (zfNat (i+1)) s) N
  have hN' : N' ∈ M.carrier := sep_mem_of_definable
    ((hJ.spec hi1).of_iff fun _ _ ↦ Iff.rfl) H.model.elem.1
  have hsub : N' ⊆ N := ZFSet.sep_subset
  have hn := def_next (P S hβ) h0 h0 hN' h0 (csIter_mem_M S (H.index i))
    (csIter_mem_M S (H.index (i+1))) hi1 (ht (P S (H.index i)).P_mem hq.1)
    (ht (pool_mem S hβ) hf)
  obtain ⟨A, hA, ha, hden, hlow, f, hf', hF, hnext⟩ :=
    labelled_antichain hn (P S hβ).P_mem hq.1 fun t htq ↦ by
      obtain ⟨a, hat, r, hrP, har⟩ := (dense_iff (H.index i) (H.sub i) hq.1).mp hv.dense _ htq
      have haP := lift_le hβ (H.sub i) hat
      obtain ⟨haR, hrN, -, -⟩ := hv.labels a haP.mem_left r hrP har
      have har' := (csIter_le_iff_of_mem S (H.index i) hβ (H.sub i) hat.mem_left
        (res_mem (H.index i) hrP)).mp haR
      obtain ⟨G, hG, haG⟩ := exists_generic M _ hat.mem_left
      obtain ⟨s, hsN, hsr, hsG, hs⟩ := hext i G hG q
        (hG.upward haG hq.1 (hat.trans htq)) hq r hrN hrP
        (hG.upward haG har'.mem_right har') ((hEJ i r).mp (hr a haP.mem_left r hrP har)).2
      obtain ⟨u, -, hua, hus⟩ := hG.directed haG hsG
      exact ⟨u, hua.trans hat, s, hsr.mem_left, lift_le hβ (H.sub i) (hua.trans (hat.trans htq)),
        lift_le hβ (H.sub i) hus, ZFSet.mem_sep.mpr ⟨hsN, hs⟩, (P S hβ).le_one _ hsr.mem_left,
        fun j hj ↦ (ZFSet.notMem_empty j hj).elim,
        LaverHitting.empty_app (H.sub (i+1)) (H.index (i+1)) s, a, haP.mem_left, r, hrP,
        lift_le hβ (H.sub i) hua, (res_self hat.mem_left).symm, har, hsr⟩
  obtain ⟨u, he, heq, hb⟩ := mix_masters (H.grow i) (H.sub (i+1)) H.proper H.model H.power
    H.carrier H.order (H.info i).1 (H.info (i+1)).1 hq (H.index (i+1)) hA ha hden hlow hf' hF
    (fun a h ↦ hsub (hnext a h).2.2.1) (fun a h ↦ (hnext a h).2.1)
  obtain ⟨F', hF', hv', hprog⟩ := record_labels (H.grow i) (H.sub (i+1)) hq.1 he.1 heq
    hA ha hden hf' hF hnext hb
  have hep := ((prefix_iff (S := S) (hβ := hβ) (H.index (i+1)) (H.sub _)).mp he.1).1
  have hv'' : Valid (P S hβ) ∅ ∅ N ∅ (stage w (i+1)) (zfNat (i+1)) u F' :=
    ⟨hv'.dense, hv'.agree, fun a ha s hs h ↦
      let h := hv'.labels a ha s hs h
      ⟨h.1, hsub h.2.1, h.2.2⟩⟩
  exact ⟨u, hep, F', hF', ⟨_, zfNat_mem_omega (i+1), rfl, _, (H.info i).2, H.entry i,
    _, (H.info (i+1)).2, H.entry (i+1), heq.symm, ⟨_, he⟩, hv'', hprog⟩, fun a ha s hs h ↦
      (hEJ (i+1) s).mpr (ZFSet.mem_sep.mp (hv'.labels a ha s hs h).2.1)⟩

omit hEJ in
private theorem unpack (i : ℕ) (h : Step S hβ E N w (zfNat i) q F q' F') :
    restrict q' (stage w i) = q ∧ IsNGenericIn M.carrier (P S (H.index (i+1))) N q' ∧
      Valid (P S hβ) ∅ ∅ N ∅ (stage w (i+1)) (zfNat (i+1)) q' F' ∧
      Progress (P S hβ) (stage w i) (stage w (i+1)) q F q' F' ∧
      Recorded (P S hβ).P E (zfNat (i+1)) F' := by
  obtain ⟨⟨m, -, rfl, k, -, hk, l, -, hl, heq, ⟨_, hg⟩, hv, hp⟩, hr⟩ := h
  have he₁ : stage w i = k := apply_eq_of_mem (isFunction_of_isFunc H.func) hk
  have he₂ : stage w (i+1) = l := apply_eq_of_mem (isFunction_of_isFunc H.func) hl
  subst k l
  exact ⟨heq.symm, hg, hv, hp, hr⟩

end Run

/-- The initial label is the same on every prefix. -/
private theorem start (H : Route S hβ θ N w) {E : ZFSet.{u}}
    (hEp : ZFSet.pair (zfNat 0) p ∈ E) (hp : p ∈ (P S hβ).P) (hpn : p ∈ N)
    (hq : (P S (H.index 0)).Le q₀ (restrict p (stage w 0))) :
    ∃ F ∈ Pool S hβ, Valid (P S hβ) ∅ ∅ N ∅ (stage w 0) (zfNat 0) q₀ F ∧
      Recorded (P S hβ).P E (zfNat 0) F ∧
      ∀ t, (P S (H.index 0)).Le t q₀ → ZFSet.pair t p ∈ F := by
  let Q := P S hβ
  let F := ZFSet.pairSep (fun t s ↦ Q.Le t (restrict p (stage w 0)) ∧ s = p) Q.P Q.P
  have hpm := H.model.trans hpn
  have hd : Definable2 M.carrier fun t s ↦ Q.Le t (restrict p (stage w 0)) ∧ s = p :=
    (((Q.delta0_le 1 0).spec (restrict_mem hpm (csIter_mem_M S (H.index 0)))).and
      ((Delta0Pred.eq nonempty 2 0).spec hpm)).toDefinable
  have hiff (t s) : ZFSet.pair t s ∈ F ↔ Q.Le t (restrict p (stage w 0)) ∧ s = p := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact h
    · rintro ⟨h, rfl⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, h.mem_left, _, hp, rfl, h, rfl⟩
  have hall (t) (h : (P S (H.index 0)).Le t q₀) : ZFSet.pair t p ∈ F :=
    (hiff _ _).mpr ⟨lift_le hβ (H.sub 0) (h.trans hq), rfl⟩
  refine ⟨F, (mem_powersetIn (prod_mem Q.P_mem Q.P_mem)).mpr
    ⟨pairSep_mem hd Q.P_mem Q.P_mem, fun z hz ↦ ?_⟩, ⟨?_, ?_, ?_⟩, ?_, hall⟩
  · obtain ⟨a, ha, s, hs, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hs⟩
  · exact (dense_iff (H.index 0) (H.sub 0) hq.mem_left).mpr fun t ht ↦
      ⟨t, .refl ht.mem_left, p, hp, hall t ht⟩
  · intro t _ s _ hts u _ b _ hub _
    exact ((hiff _ _).mp hts).2.trans ((hiff _ _).mp hub).2.symm
  · intro t _ s _ hts
    obtain ⟨h, rfl⟩ := (hiff _ _).mp hts
    exact ⟨h, hpn, Q.le_one _ hp, fun i hi ↦ (ZFSet.notMem_empty i hi).elim,
      LaverHitting.empty_app (H.sub 0) (H.index 0) _⟩
  · intro t _ s _ hts
    obtain ⟨-, rfl⟩ := (hiff _ _).mp hts
    exact hEp

/-- **Labelled fusion.** If the requirements can be extended along the route, then below a
condition of `N` satisfying the initial requirement there is one below which all requirements
hold densely for conditions of `N`. -/
theorem exists_fusion (H : Route S hβ θ N w) (hJ : Definable2 M.carrier J)
    (hext : Extends H J) (hp : p ∈ (P S hβ).P) (hpn : p ∈ N) (hJp : J (zfNat 0) p) :
    ∃ r, (P S hβ).Le r p ∧
      ∀ (i : ℕ) (v), (P S hβ).Le v r → ∃ u, (P S hβ).Le u v ∧
        ∃ s ∈ N, (P S hβ).Le u s ∧ J (zfNat i) s := by
  let E := ZFSet.pairSep J ZFSet.omega N
  have hE : E ∈ M.carrier := pairSep_mem hJ omega_mem H.model.elem.1
  have hEJ (i : ℕ) (s : ZFSet.{u}) : ZFSet.pair (zfNat i) s ∈ E ↔ s ∈ N ∧ J (zfNat i) s := by
    constructor
    · intro h
      obtain ⟨_, -, _, hs, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hs, h⟩
    · exact fun ⟨hs, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega i, _, hs, rfl, h⟩
  obtain ⟨hK, hKl, hpow⟩ := csIter_reflect_stage S H.model.mem H.model.regular hβ H.power
    H.model.elem H.carrier H.order (H.index 0) (H.sub 0) (H.info 0).1
  obtain ⟨q₀, -, hq₀, hg⟩ := csIter_isProper_of_shelahIH S (H.index 0)
    (csIter_shelah_extension S H.proper (H.index 0)) θ H.model.mem H.model.regular H.model.large
    hpow N H.model.elem hK hKl _ (res_mem (H.index 0) hp) (H.model.restrict_mem hpn (H.info 0).1)
  obtain ⟨y, hy, hv, hrec, hfirst⟩ := start H ((hEJ 0 p).mpr ⟨hpn, hJp⟩) hp hpn hq₀
  have hx := ((prefix_iff (S := S) (hβ := hβ) (H.index 0) (H.sub 0)).mp hg.1).1
  obtain ⟨f, hf, hF, q, F, rfl, rfl, he, hs⟩ := partial_sequence (P S hβ).P_mem (pool_mem S hβ)
    hx hy (R := Step S hβ E N w) (def_step S hβ hE H.model.elem.1 H.mem)
  have hpool (i : ℕ) : F i ∈ Pool S hβ := by
    have h := apply_mem_codomain hF (zfNat_mem_omega i)
    rw [he] at h
    exact (ZFSet.pair_mem_prod.mp h).2
  have hv' (i : ℕ) : IsNGenericIn M.carrier (P S (H.index i)) N (q i) ∧
      Valid (P S hβ) ∅ ∅ N ∅ (stage w i) (zfNat i) (q i) (F i) ∧
      Recorded (P S hβ).P E (zfNat i) (F i) := by
    induction i with
    | zero => exact ⟨hg, hv, hrec⟩
    | succ i ih =>
      have h := unpack H i (hs i (exists_step H hEJ hJ hext i ih.1 (hpool i) ih.2.1 ih.2.2))
      exact ⟨h.2.1, h.2.2.1, h.2.2.2.2⟩
  have hstep (i : ℕ) := unpack H i
    (hs i (exists_step H hEJ hJ hext i (hv' i).1 (hpool i) (hv' i).2.1 (hv' i).2.2))
  have hC : N ∪ Pool S hβ ∈ M.carrier := union_mem H.model.elem.1 (pool_mem S hβ)
  have hw : ZFSet.IsFunc ZFSet.omega ((N ∪ Pool S hβ) ∩ β) w := by
    refine ⟨fun z hz ↦ ?_, H.func.2⟩
    obtain ⟨a, ht, b, hb, rfl⟩ := ZFSet.mem_prod.mp (H.func.1 hz)
    obtain ⟨hN, hb⟩ := ZFSet.mem_inter.mp hb
    exact ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_inter.mpr ⟨ZFSet.mem_union.mpr (.inl hN), hb⟩⟩
  have hF' : ZFSet.IsFunc ZFSet.omega (ZFSet.prod (P S hβ).P (N ∪ Pool S hβ)) f := by
    refine ⟨fun z hz ↦ ?_, hF.2⟩
    obtain ⟨a, ht, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hz)
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hb
    exact ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_union.mpr (.inr hy)⟩⟩
  obtain ⟨r, hr, hres, -⟩ := csIter_limit_union_of_seq S hβ hC hf hw H.inc hF' q F he
    (fun i ↦ (hv' i).1.1) (fun i ↦ ZFSet.mem_union.mpr (.inr (hpool i))) (fun i ↦ (hstep i).1)
  have L : Labelled H.sequence ∅ ∅ ∅ r q F := ⟨hr, hres, fun i ↦ M.model.trans (pool_mem S hβ)
    (hpool i), fun i ↦ (hv' i).2.1, fun i ↦ (hstep i).2.2.2.1⟩
  have hwit (i : ℕ) (v) (hvr : (P S hβ).Le v r) : ∃ u, (P S hβ).Le u v ∧
      ∃ s ∈ N, (P S hβ).Le u s ∧ J (zfNat i) s := by
    obtain ⟨a, ha, s, hs, has⟩ := (dense_iff (H.index i) (H.sub i) (hv' i).1.1).mp
      (hv' i).2.1.dense _ (L.restrict_le hvr i)
    obtain ⟨_, _, hzv, hza⟩ := csIterConcat_props S (H.index i) hβ (H.sub i)
      ha.mem_left hvr.mem_left ha
    obtain ⟨hsN, hJs⟩ := (hEJ i s).mp ((hv' i).2.2 a hza.mem_right s hs has)
    exact ⟨_, hzv, s, hsN, L.below_choice i (hzv.trans hvr) ha.mem_left hza hs has, hJs⟩
  refine ⟨r, ?_, hwit⟩
  exact L.below_choice 0 (.refl hr) (hv' 0).1.1
    (by simpa [hres 0] using csIter_le_restrict_self S (H.index 0) hβ (H.sub 0) hr) hp
    (hfirst _ (.refl hq₀.mem_left))

end TopologyByExample.Forcing.LabelFusion
