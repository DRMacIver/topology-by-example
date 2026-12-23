/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.CompactLSpaces2.Guide
public import TopologyByExample.Forcing.CompactLSpaces.Incomparable
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# Good nodes

Let `K` be a countable elementary submodel, and for each `i` let a set of systems in `K` be given,
which are the settled ones for the task `i`. A node of a system `p` is good for the task `i` if
there is a stronger system in `K` with this root and with large norms, below which finitely many
settled systems are predense. We show that a node is good if its successors which are good have a
large norm, and that a node is good if a system above it touches the task.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel PPointLimit CccPrecaliber FilterMiller

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T R O A H U W p p' q r r' E a F b o ρ x θ K : ZFSet.{u}} {i k l n : ℕ}

/-- The node `(E, a)` of `p` is good for the task `i`. -/
def Good (V : Set ZFSet.{u}) [TransitiveModel V] (T R K W : ZFSet.{u}) (i n : ℕ)
    (p E a : ZFSet.{u}) : Prop :=
  ∃ q ∈ K, ∃ U ∈ fin V (conds V T R), (∀ g ∈ U, ZFSet.pair (zfNat i) g ∈ W) ∧
    IsJoin V T R p E a n U q

theorem Good.mono (h : Good V T R K W i n p' E a) (hp : Below p' p) : Good V T R K W i n p E a := by
  obtain ⟨q, hq, U, hU, hUW, h⟩ := h
  exact ⟨q, hq, U, hU, hUW, h.mem, h.below.trans hp, h.root, h.norm, h.predense⟩

/-- The settled systems belong to the submodel. -/
def IsSettledSet (V : Set ZFSet.{u}) [TransitiveModel V] (T R K W : ZFSet.{u}) : Prop :=
  ∀ i : ℕ, ∀ g, ZFSet.pair (zfNat i) g ∈ W → g ∈ K ∧ g ∈ conds V T R

theorem finite_mem_submodel (hK : Model V θ K) {s : Set ZFSet.{u}} (hs : s.Finite)
    (hne : ∃ x, x ∈ K) (h : ∀ x ∈ s, x ∈ K) : ∃ w ∈ K, ∀ x, x ∈ w ↔ x ∈ s := by
  obtain ⟨w, -, -, hw⟩ := CohenSymmetry.realise_finite (M := V) hs fun x hx ↦ hK.trans (h x hx)
  obtain ⟨y, hy⟩ := hne
  exact ⟨w, hK.finite_mem hy (hs.subset fun x hx ↦ (hw x).mp hx) fun z hz ↦ h z ((hw z).mp hz), hw⟩

/-- A system which joins settled systems shows that a node is good. -/
theorem good_of_join (hG : IsGuide V T R O θ K) (hC : conds V T R ∈ V)
    (hW : IsSettledSet V T R K W) (hp : p ∈ K) (hpC : p ∈ conds V T R) (hn : Nd p l E a)
    (hU : {g | g ∈ U}.Finite) (hUW : ∀ g ∈ U, ZFSet.pair (zfNat i) g ∈ W)
    (h : IsJoin V T R p E a n U q) : Good V T R K W i n p E a := by
  have hUK := hG.model.finite_mem hp hU fun g hg ↦ (hW i g (hUW g hg)).1
  have hUF : U ∈ fin V (conds V T R) :=
    (mem_fin hC).mpr ⟨fun g hg ↦ (hW i g (hUW g hg)).2, hU⟩
  obtain ⟨q, hq, h⟩ := hG.join p hp hpC l E a hn n U hUK hUF ⟨q, h⟩
  exact ⟨q, hq, U, hUF, hUW, h⟩

/-- Finitely many countable sets closed downwards are contained in one such set. -/
theorem exists_cone {ι : Type*} [Finite ι] (hT : T ∈ V) {D : ι → ZFSet.{u}}
    (hD : ∀ s, IsCone V T R (D s)) : ∃ D', IsCone V T R D' ∧ ∀ s, D s ⊆ D' := by
  obtain ⟨C, hC, hCf, hCe⟩ := CohenSymmetry.realise_finite (M := V) (Set.finite_range D) (by
    rintro _ ⟨s, rfl⟩
    exact (hD s).mem)
  refine ⟨_, ⟨sep_mem_of_definable (P := fun x ↦ ∃ c ∈ C, x ∈ c) (by zfdef) hT,
    isCountableIn_biUnion hC hT (isCountableIn_of_isFiniteIn hC hCf) (R := fun c x ↦ x ∈ c)
      (by zfdef) fun c hc ↦ ?_, ZFSet.sep_subset, fun x hx y hy hyx ↦ ?_⟩, fun s x hx ↦ ?_⟩
  · obtain ⟨s, rfl⟩ := (hCe c).mp hc
    have hs := (hD s).mem
    exact isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hT) hs
      (fun x hx ↦ (ZFSet.mem_sep.mp hx).2) (hD s).countable
  · obtain ⟨-, c, hc, hx⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨s, rfl⟩ := (hCe c).mp hc
    exact ZFSet.mem_sep.mpr ⟨hy, D s, hc, (hD s).down x hx y hy hyx⟩
  · exact ZFSet.mem_sep.mpr ⟨(hD s).sub hx, D s, (hCe _).mpr ⟨s, rfl⟩, hx⟩

/-- **Good successors.** A node is good if its good successors have a large norm. -/
theorem good_of_succ (hT : IsThinTree V T R) (hG : IsGuide V T R O θ K)
    (hW : IsSettledSet V T R K W) (hp : p ∈ K) (hpC : p ∈ conds V T R) (hw : Nd p l E a)
    (h : ∀ Y : Set ZFSet.{u}, (∀ y ∈ Y, y ∈ T) → Y.encard ≤ n → ∃ E' a', Nd p (l + 1) E' a' ∧
      Above E a E' a' ∧ Off R a' E Y ∧ Good V T R K W i n p E' a') : Good V T R K W i n p E a := by
  have hC := conds_mem hT.mem hT.rel_mem
  have hps := ((mem_conds hT.mem).mp hpC).2
  let ι := {z : ZFSet.{u} // ∃ E' a', z = ZFSet.pair E' a' ∧ Nd p (l + 1) E' a' ∧ Above E a E' a' ∧
    Good V T R K W i n p E' a'}
  have hι : Finite ι := ((hps.level (l + 1)).subset (t := {z | ∃ E' a', z = ZFSet.pair E' a' ∧
    Nd p (l + 1) E' a' ∧ Above E a E' a' ∧ Good V T R K W i n p E' a'}) fun z ⟨E', a', he, hn, _⟩ ↦
      ⟨E', a', he, hn⟩).to_subtype
  choose F A he hn ha q hqK U hU hUW hq using fun s : ι ↦ s.property
  obtain ⟨D, hD, hDs⟩ := exists_cone hT.mem fun s ↦ isCone_dm hT.mem (hq s).mem
  have hDs' s x (hx : InDom (q s) x) : x ∈ D :=
    hDs s ((mem_dm ((mem_conds hT.mem).mp (hq s).mem).2).mpr hx)
  choose t ht htq htD htr htn _ _ using fun s ↦ exists_fill (e₀ := ∅) hT (hq s).mem (hq s).root hD
    (hDs' s) (by simp) (ZFSet.empty_subset _) (fun x hx ↦ (ZFSet.notMem_empty x hx).elim) 0
  have hE (E : ZFSet.{u}) : E ∪ ∅ = E := ZFSet.ext fun x ↦ ZFSet.mem_union.trans
    (or_iff_left (ZFSet.notMem_empty x))
  simp only [hE] at htr
  obtain ⟨q', hq', h1, h2, h3, H, -, hHf, hHU, h4⟩ := exists_join (n := n) hT hpC hw ht
    (fun s ↦ (htq s).trans (hq s).below) htD htr ha (fun s s' hs ↦ Subtype.ext (by
      obtain ⟨h1, h2⟩ := hps.sep (hn s) (hn s') hs
      rw [he s, he s', h1, h2]))
    (fun s ↦ htn s n 0 0 (hq s).norm fun _ _ ↦ Nat.zero_le _) (fun Y hY hc ↦ by
      obtain ⟨E', a', h1, h2, h3, h4⟩ := h Y hY hc
      let s : ι := ⟨_, E', a', rfl, h1, h2, h4⟩
      obtain ⟨h5, h6⟩ := ZFSet.pair_inj.mp (he s)
      exact ⟨s, h6 ▸ h3⟩)
    (G := U) fun s ↦ ⟨TransitiveModel.trans (fin_mem hC) (hU s), ((mem_fin hC).mp (hU s)).2,
      fun r hr hrt ↦ (hq s).predense r hr (hrt.trans (htq s))⟩
  exact good_of_join hG hC hW hp hpC hw hHf (fun g hg ↦ (hHU g hg).elim fun s ↦ hUW s g)
    ⟨hq', h1, h2, h3, h4⟩

/-- The families in `K` with the member `(o, ρ)`, for a finite set `ρ` disjoint from `K`, have
members `(o', ρ')` in `K` such that `o'` has the property `S` and `ρ'` is incomparable with `ρ`. -/
def HasCopies (V : Set ZFSet.{u}) [TransitiveModel V] (T R O K : ZFSet.{u})
    (S : ZFSet.{u} → Prop) (o : ZFSet.{u}) : Prop :=
  ∀ X ∈ K, X ⊆ ZFSet.prod O (fin V T) → ∀ ρ, ZFSet.pair o ρ ∈ X → (∀ x ∈ ρ, x ∉ K) →
    ∃ o' ρ', ZFSet.pair o' ρ' ∈ X ∧ ZFSet.pair o' ρ' ∈ K ∧ S o' ∧ Free R ρ' ρ

/-- The elements which occur in a system of the submodel belong to it. -/
theorem InDom.mem_submodel (hK : Model V θ K) (hT : T ∈ V) (hpK : p ∈ K) (hp : IsSys T R p)
    (h : InDom p x) : x ∈ K := by
  obtain ⟨j, E, a, hn, hx⟩ := h
  have hE := (hn.mem_submodel hK hT hpK hp).1
  exact hK.countable_subset hE (isCountableIn_of_finite (hK.trans hE) (hp.fin hn)) hx

/-- **Touched tasks.** Let `r` be stronger than `p`, let `r` touch the task given by `A`, and let
the norms of `r` be large from the node `(E, a)` on. If the elements of `K` in `a` belong to the
trace of this node, then this trace is good. -/
theorem good_of_touch (hT : IsThinTree V T R) (hG : IsGuide V T R O θ K)
    (hW : IsSettledSet V T R K W) (hp : p ∈ K) (hpC : p ∈ conds V T R)
    (hA : A ∈ K) (hAs : A ⊆ ZFSet.prod (conds V T R) O)
    (hAd : ∀ r o r', ZFSet.pair r o ∈ A → r' ∈ conds V T R → Below r' r → ZFSet.pair r' o ∈ A)
    {S : ZFSet.{u} → Prop} (hAW : ∀ g ∈ K, ∀ o, ZFSet.pair g o ∈ A → S o →
      ZFSet.pair (zfNat i) g ∈ W) (hS : HasCopies V T R O K S o)
    (hr : r ∈ conds V T R) (hro : ZFSet.pair r o ∈ A) (hrp : Below r p) (hrn : NormFrom T R r n k)
    (hE : Nd r k E a) (hF : Nd p l F b) (ht : Trace p E a F b) (haK : ∀ x ∈ a, x ∈ K → x ∈ b) :
    Good V T R K W i n p F b := by
  have hTV := hT.mem
  have hC := conds_mem hTV hT.rel_mem
  have hK := hG.model
  have hF' := fin_mem hTV
  obtain ⟨hrV, hrs⟩ := (mem_conds hTV).mp hr
  have hps := ((mem_conds hTV).mp hpC).2
  obtain ⟨hFE, hEF, hab⟩ := ht
  -- the new part of the root
  let ρ := ZFSet.sep (· ∉ b) a
  have hmρ {x} : x ∈ ρ ↔ x ∈ a ∧ x ∉ b := ZFSet.mem_sep
  have hba {x} (hx : x ∈ b) : x ∈ a := (hab x (hF.inDom (hps.mem hF hx))).mpr hx
  have hu : b ∪ ρ = a := ZFSet.ext fun x ↦ by
    rw [ZFSet.mem_union, hmρ]
    exact ⟨fun h ↦ h.elim hba And.left, fun h ↦ or_iff_not_imp_left.mpr fun h' ↦ ⟨h, h'⟩⟩
  have hρ : ρ ∈ fin V T := (mem_fin hTV).mpr ⟨fun x hx ↦ hrs.sub hE (hrs.mem hE (hmρ.mp hx).1),
    (hrs.fin hE).subset fun x hx ↦ hrs.mem hE (hmρ.mp hx).1⟩
  have hρK x (hx : x ∈ ρ) : x ∉ K := fun h ↦ (hmρ.mp hx).2 (haK x (hmρ.mp hx).1 h)
  have ho : o ∈ O := (ZFSet.pair_mem_prod.mp (hAs hro)).2
  obtain ⟨r₁, hr₁, hr₁r, -, hr₁e, hr₁n, -⟩ := exists_part hT hr hE
  have hab' : Above F b E (b ∪ ρ) := hu.symm ▸ ⟨hFE, fun x hx ↦ hab x (hF.inDom hx)⟩
  -- choose systems in the submodel one after the other
  have key m : ∃ s σ : ℕ → ZFSet.{u}, ∀ j < m, (s j ∈ K ∧ ZFSet.pair (zfNat i) (s j) ∈ W) ∧
      (σ j ∈ K ∧ σ j ∈ fin V T ∧ Free R (σ j) ρ) ∧ (∃ U P o', (∀ j' < j, s j' ∈ U ∧ σ j' ⊆ P) ∧
        IsCandidate V T R p F b n A U P o' (σ j) (s j)) := by
    induction m with
    | zero => exact ⟨fun _ ↦ ∅, fun _ ↦ ∅, fun j hj ↦ absurd hj (Nat.not_lt_zero j)⟩
    | succ m ih =>
      obtain ⟨s, σ, h⟩ := ih
      obtain ⟨U, hU, hUe⟩ := finite_mem_submodel hK ((Set.finite_lt_nat m).image s) ⟨p, hp⟩ (by
        rintro _ ⟨j, hj, rfl⟩
        exact (h j hj).1.1)
      obtain ⟨P, hP, hPe⟩ := finite_mem_submodel hK (Set.Finite.biUnion (Set.finite_lt_nat m)
        (t := fun j ↦ {x | x ∈ σ j}) fun j hj ↦ ((mem_fin hTV).mp (h j hj).2.1.2.1).2) ⟨p, hp⟩ (by
          intro x hx
          obtain ⟨j, hj, hx⟩ := Set.mem_iUnion₂.mp hx
          have hσ := (h j hj).2.1
          exact hK.countable_subset hσ.1 (isCountableIn_of_finite (hK.trans hσ.1)
            ((mem_fin hTV).mp hσ.2.1).2) hx)
      have hUs g (hg : g ∈ U) : g ∈ K ∧ g ∈ conds V T R := by
        obtain ⟨j, hj, rfl⟩ := (hUe g).mp hg
        exact hW i _ (h j hj).1.2
      have hPs x : x ∈ P ↔ ∃ j < m, x ∈ σ j := (hPe x).trans (by simp)
      have hUf : U ∈ fin V (conds V T R) := (mem_fin hC).mpr ⟨fun g hg ↦ (hUs g hg).2,
        ((Set.finite_lt_nat m).image s).subset fun g hg ↦ (hUe g).mp hg⟩
      have hPf : P ∈ fin V T := (mem_fin hTV).mpr ⟨fun x hx ↦ by
        obtain ⟨j, hj, hx⟩ := (hPs x).mp hx
        exact ((mem_fin hTV).mp (h j hj).2.1.2.1).1 hx, by
          refine (Set.Finite.biUnion (Set.finite_lt_nat m) (t := fun j ↦ {x | x ∈ σ j}) fun j hj ↦
            ((mem_fin hTV).mp (h j hj).2.1.2.1).2).subset fun x hx ↦ ?_
          exact (hPe x).mp hx⟩
      obtain ⟨X, hX, hXs, hXe, hXp⟩ := hG.family p hp hpC l F b hF n A hA hAs U hU hUf P hP hPf
      have hfree x (hx : x ∈ ρ) y (hy : y ∈ P) : ZFSet.pair x y ∉ R ∧ ZFSet.pair y x ∉ R := by
        obtain ⟨j, hj, hy⟩ := (hPs y).mp hy
        exact ((h j hj).2.1.2.2 y hy x hx).symm
      obtain ⟨o', ρ', h1, h2, h3, h4⟩ := hS X hX hXs ρ ((hXe o ρ ho hρ).mpr ⟨r₁, hr₁,
        hAd r o r₁ hro hr₁ hr₁r, hr₁r.trans hrp, hr₁n n k hrn le_rfl,
        ⟨E, (hE.mem_model hrV).1, hu.symm ▸ hr₁e, hab', hEF⟩,
        fun x hx hxp ↦ hρK x hx (hxp.mem_submodel hK hTV hp hps),
        fun g hg x hx hxg ↦ hρK x hx (hxg.mem_submodel hK hTV (hUs g hg).1
          ((mem_conds hTV).mp (hUs g hg).2).2),
        hfree⟩) hρK
      · obtain ⟨g, hg, hgc⟩ := hXp o' ρ' h1 h2
        refine ⟨Function.update s m g, Function.update σ m ρ', fun j hj ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
        · obtain ⟨h5, h6, U', P', o₁, h7, h8⟩ := h j hj
          rw [Function.update_of_ne hj.ne, Function.update_of_ne hj.ne]
          refine ⟨h5, h6, U', P', o₁, fun j' hj' ↦ ?_, h8⟩
          rw [Function.update_of_ne (hj'.trans hj).ne, Function.update_of_ne (hj'.trans hj).ne]
          exact h7 j' hj'
        · rw [Function.update_self, Function.update_self]
          refine ⟨⟨hg, hAW g hg o' hgc.rel h3⟩, ⟨(hK.unpair h2).2,
            (ZFSet.pair_mem_prod.mp (hXs h1)).2, h4⟩, U, P, o', fun j' hj' ↦ ?_, hgc⟩
          rw [Function.update_of_ne hj'.ne, Function.update_of_ne hj'.ne]
          exact ⟨(hUe _).mpr ⟨j', hj', rfl⟩, fun x hx ↦ (hPs x).mpr ⟨j', hj', hx⟩⟩
  obtain ⟨s, σ, h⟩ := key (n + 1)
  have hsW j (hj : j < n + 1) := (h j hj).1.2
  choose! U P o' hUP hc using fun j hj ↦ (h j hj).2.2
  have hself {q g : ZFSet.{u}} (hq : Below q g) :
      g ∈ V → g ∈ V ∧ {x | x ∈ ({g} : ZFSet.{u})}.Finite ∧ Predense V T R q {g} := fun hg ↦
    ⟨hg, by simp, fun r hr hrq ↦ ⟨g, ZFSet.mem_singleton.mpr rfl, r, hr, .refl, hrq.trans hq⟩⟩
  by_cases h0 : ∃ j < n + 1, σ j = ∅
  · -- one system without a new part is enough
    obtain ⟨j, hj, hσ⟩ := h0
    obtain ⟨E₁, -, hE₁, ha₁, -⟩ := (hc j hj).root
    obtain ⟨q, hq, h1, h2, h3, H, -, hHf, hHU, h4⟩ := exists_join (ι := Unit) (n := n)
      (t := fun _ ↦ s j) (D := dm T (s j)) hT hpC hF (fun _ ↦ (hc j hj).mem)
      (fun _ ↦ (hc j hj).below)
      (fun _ x ↦ (mem_dm ((mem_conds hTV).mp (hc j hj).mem).2).symm) (fun _ ↦ hE₁) (fun _ ↦ ha₁)
      (fun _ _ _ ↦ rfl) (fun _ ↦ (hc j hj).norm) (fun Y _ _ ↦ ⟨(), fun x hx hxF ↦ by
        rw [hσ, ZFSet.mem_union] at hx
        exact (hxF (hps.mem hF (hx.resolve_right (ZFSet.notMem_empty x)))).elim⟩)
      (G := fun _ ↦ {s j}) fun _ ↦ ⟨singleton_mem (hK.trans (h j hj).1.1),
        (hself .refl (hK.trans (h j hj).1.1)).2⟩
    refine good_of_join hG hC hW hp hpC hF hHf (fun g hg ↦ ?_) ⟨hq, h1, h2, h3, h4⟩
    obtain ⟨-, hg⟩ := hHU g hg
    exact ZFSet.mem_singleton.mp hg ▸ hsW j hj
  · push Not at h0
    choose! E₁ _ hE₁ ha₁ _ using fun j hj ↦ (hc j hj).root
    have hss j (hj : j < n + 1) := ((mem_conds hTV).mp (hc j hj).mem).2
    have hσE {j x} (hj : j < n + 1) (hx : x ∈ σ j) : x ∈ E₁ j :=
      (hss j hj).mem (hE₁ j hj) (ZFSet.mem_union.mpr (.inr hx))
    obtain ⟨D, hD, hDs⟩ := exists_cone hTV fun j : Fin (n + 1) ↦
      isCone_dm hTV (hc j j.isLt).mem
    have hDs' (j : Fin (n + 1)) x (hx : InDom (s j) x) : x ∈ D :=
      hDs j ((mem_dm (hss j j.isLt)).mpr hx)
    -- the new parts of the later systems
    have hex (j : Fin (n + 1)) : ∃ e : ZFSet.{u}, {x | x ∈ e}.Finite ∧
        ∀ x, x ∈ e ↔ ∃ j' : Fin (n + 1), j < j' ∧ x ∈ σ j' := by
      have hf : {x | ∃ j' : Fin (n + 1), j < j' ∧ x ∈ σ j'}.Finite :=
        (Set.finite_iUnion fun j' : Fin (n + 1) ↦
          ((mem_fin hTV).mp (h j' j'.isLt).2.1.2.1).2).subset
            fun x ⟨j', _, hx⟩ ↦ Set.mem_iUnion.mpr ⟨j', hx⟩
      obtain ⟨e, -, -, he⟩ := CohenSymmetry.realise_finite (M := V) hf fun x ⟨j', _, hx⟩ ↦
        TransitiveModel.trans hTV (((mem_fin hTV).mp (h j' j'.isLt).2.1.2.1).1 hx)
      exact ⟨e, hf.subset fun x hx ↦ (he x).mp hx, he⟩
    choose e hef he using hex
    choose t ht hts htD htr htn _ _ using fun j : Fin (n + 1) ↦ exists_fill (e₀ := e j) hT
      (hc j j.isLt).mem (hE₁ j j.isLt) hD (hDs' j) (hef j) (fun x hx ↦ by
        obtain ⟨j', -, hx⟩ := (he j x).mp hx
        exact hDs' j' x ((hE₁ j' j'.isLt).inDom (hσE j'.isLt hx))) (fun x hx ↦ by
        obtain ⟨j', hj', hx⟩ := (he j x).mp hx
        exact (hc j' j'.isLt).apart _ (hUP j' j'.isLt j hj').1 x hx) 0
    have hroot {j j' : Fin (n + 1)} (hj : j < j') (hs : ∀ x ∈ E₁ j ∪ e j, x ∈ E₁ j' ∪ e j' →
        (x ∈ b ∪ σ j ↔ x ∈ b ∪ σ j')) : False := by
      obtain ⟨x, hx⟩ : ∃ x, x ∈ σ j' := by
        by_contra hx
        exact h0 j' j'.isLt ((ZFSet.eq_empty _).mpr fun x h ↦ hx ⟨x, h⟩)
      have hxj := (hs x (ZFSet.mem_union.mpr (.inr ((he j x).mpr ⟨j', hj, hx⟩)))
        (ZFSet.mem_union.mpr (.inl (hσE j'.isLt hx)))).mpr (ZFSet.mem_union.mpr (.inr hx))
      exact (hc j' j'.isLt).apart _ (hUP j' j'.isLt j hj).1 x hx
        ((hE₁ j j.isLt).inDom ((hss j j.isLt).mem (hE₁ j j.isLt) hxj))
    have hrw (j : Fin (n + 1)) : Above F b (E₁ j ∪ e j) (b ∪ σ j) :=
      ⟨fun x hx ↦ ZFSet.mem_union.mpr (.inl ((ha₁ j j.isLt).1 hx)), (ha₁ j j.isLt).2⟩
    have hra (j j' : Fin (n + 1)) (hs : ∀ x ∈ E₁ j ∪ e j, x ∈ E₁ j' ∪ e j' →
        (x ∈ b ∪ σ j ↔ x ∈ b ∪ σ j')) : j = j' := by
      rcases lt_trichotomy j j' with hj | hj | hj
      exacts [(hroot hj hs).elim, hj, (hroot hj fun x h1 h2 ↦ (hs x h2 h1).symm).elim]
    have hN (Y : Set ZFSet.{u}) (hY : ∀ y ∈ Y, y ∈ T) (hcY : Y.encard ≤ n) :
        ∃ j : Fin (n + 1), Off R (b ∪ σ j) F Y := by
      by_contra hno
      simp only [Off, not_exists, not_forall] at hno
      choose y hy hyF z hz hyz using hno
      have hyσ (j : Fin (n + 1)) : y j ∈ σ j := (ZFSet.mem_union.mp (hy j)).resolve_left fun h ↦
        hyF j (hps.mem hF h)
      have hyT (j : Fin (n + 1)) : y j ∈ T := ((mem_fin hTV).mp (h j j.isLt).2.1.2.1).1 (hyσ j)
      have hinj' {j j' : Fin (n + 1)} (hj : j < j') : z j ≠ z j' := fun hzz ↦ by
        have hf := (hc j' j'.isLt).free _ (hyσ j') _ ((hUP j' j'.isLt j hj).2 (hyσ j))
        rcases hT.tree _ (hyT j) _ (hyT j') _ (hY _ (hz j)) (not_not.mp (hyz j))
          (hzz ▸ not_not.mp (hyz j')) with h' | h'
        exacts [hf.2 h', hf.1 h']
      have hinj : Function.Injective z := fun j j' hzz ↦ by
        rcases lt_trichotomy j j' with hj | hj | hj
        exacts [(hinj' hj hzz).elim, hj, (hinj' hj hzz.symm).elim]
      have h1 : (Set.range z).encard ≤ n := (Set.encard_le_encard (by
        rintro _ ⟨j, rfl⟩
        exact hz j)).trans hcY
      rw [← Set.image_univ, hinj.injOn.encard_image, Set.encard_univ,
        ENat.card_eq_coe_fintype_card, Fintype.card_fin] at h1
      have h2 : n + 1 ≤ n := by exact_mod_cast h1
      omega
    obtain ⟨q, hq, h1, h2, h3, H, -, hHf, hHU, h4⟩ := exists_join (n := n) hT hpC hF ht
      (fun j ↦ (hts j).trans (hc j j.isLt).below) htD htr hrw hra
      (fun j ↦ htn j n 0 0 (hc j j.isLt).norm fun _ _ ↦ Nat.zero_le _) hN
      (G := fun j ↦ {s j}) fun j ↦ ⟨singleton_mem (hK.trans (h j j.isLt).1.1),
        (hself (hts j) (hK.trans (h j j.isLt).1.1)).2⟩
    refine good_of_join hG hC hW hp hpC hF hHf (fun g hg ↦ ?_) ⟨hq, h1, h2, h3, h4⟩
    obtain ⟨j, hg⟩ := hHU g hg
    exact ZFSet.mem_singleton.mp hg ▸ hsW j j.isLt

end TopologyByExample.Forcing.CompactLSpaces
