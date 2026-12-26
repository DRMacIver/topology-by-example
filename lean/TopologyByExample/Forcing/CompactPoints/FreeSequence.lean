/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.FreeTransfer
public import TopologyByExample.Forcing.CompactPoints.Proper
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.NoNewReals.Chain
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Proper.Basic
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# The free sequence given by a generic filter

Let `G` be a generic filter for the poset of a decreasing sequence of closed sets of points, and
let `T` be the set of points which belong to some condition in `G`. If `p` is in `G`, then each
member of `T` belongs to `p` or to the set of the sequence given by `p`, but not to both. We choose
conditions `p_ξ` in `G` and points `z_ξ` in `T` such that `z_ξ` belongs to `p_η` if and only if
`ξ < η`. The pairs of far sets which belong to the conditions `p_ξ` are a free sequence of length
`ω₁`, and the points `z_ξ` are its witnesses.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open FarRelationRows TransitiveModel TreePoset ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I : ZFSet.{u}}
variable {W b p α β ξ : ZFSet.{u}}

private theorem exists_common (hα : α ∈ aleph1In V) (hβ : β ∈ aleph1In V) :
    ∃ γ ∈ aleph1In V, α ⊆ γ ∧ β ⊆ γ := by
  have ho := isOrdinal_aleph1In (M := V)
  rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hα) (ho.mem hβ) with h | rfl | h
  · exact ⟨β, hβ, (ho.mem hβ).isTransitive _ h, fun _ h ↦ h⟩
  · exact ⟨α, hα, fun _ h ↦ h, fun _ h ↦ h⟩
  · exact ⟨α, hα, fun _ h ↦ h, (ho.mem hα).isTransitive _ h⟩

namespace PointSetting

/-- A point of a condition does not belong to the set of the sequence given by the condition. -/
theorem not_at_of_mem_sup (S : PointSetting V R k I) (hp : p ∈ conds V R k I) (hξ : ξ ∈ sup p) :
    ¬ At I ξ (ht p) := fun h ↦ by
  obtain ⟨-, -, -, W, hW, b, hb, hf, hs, hB⟩ := mem_conds hp
  exact S.not_in_of_far hf (hs ξ hξ) (hB ξ (S.in_reals (hs ξ hξ)).1 h)

/-- **Extending conditions.** Each condition has a stronger one of height at least `β` with an
point which contains the set with number `β`. -/
theorem exists_extend (S : PointSetting V R k I) (hC : Close V R k I) (hP : Pointed V R k I)
    (hp : p ∈ conds V R k I) (hβ : β ∈ aleph1In V) :
    ∃ q ∈ conds V R k I, CondLe k I q p ∧ β ⊆ ht q ∧ ∃ y ∈ sup q, At I y β := by
  have h1 := aleph1In_mem (M := V)
  have hO := isOrdinal_aleph1In (M := V)
  have hkV := S.filt_mem
  obtain ⟨h2, h3, h4, W, hW, b, hb, hWb, hWp, hBb⟩ := mem_conds hp
  obtain ⟨h5, h6, h7⟩ := (mem_ctbl h1).mp h2
  obtain ⟨h8, h9, h10⟩ := (mem_ctbl S.proms_mem).mp h4
  -- a common bound for the promises
  have hd : Definable2 V fun f γ ↦ ∀ ξ ∈ aleph1In V, At I ξ γ →
      Often V (Inside V R k ξ) f :=
    .ball' (.const h1) (.imp (.mem' (.pair (.var 0) (.var 2)) (.const S.seq_mem))
      ((definable_often S.definable_inside).app (.var 1) (.var 0)))
  obtain ⟨α, hα, hαb⟩ := exists_countable_bound h8 h10 hd fun f hf ↦ by
    obtain ⟨hf, -, hfp⟩ := mem_proms.mp (h9 hf)
    exact S.exists_bound hC hf hfp
  obtain ⟨β₁, hβ₁, hαβ, hpβ⟩ := exists_common hα h3
  obtain ⟨β₂, hβ₂, h12, hββ⟩ := exists_common hβ₁ hβ
  obtain ⟨y, hy, hyB⟩ := S.exists_at hβ₂
  have hyl {γ} (hγ : γ ∈ aleph1In V) (h : γ ⊆ β₂) : At I y γ :=
    S.at_le h hγ hyB
  have hyp : At I y (ht p) := hyl h3 fun _ h ↦ h12 (hpβ h)
  have hyn : y ∉ sup p := fun h ↦ S.not_at_of_mem_sup hp h hyp
  obtain ⟨W', hW', hyi, b', hb', hWb', γ, hγ, hγb⟩ := hP y hy
  obtain ⟨β₃, hβ₃, h23, hγ3⟩ := exists_common hβ₂ hγ
  have hyV := trans h1 hy
  have hsV := insert_mem hyV h5
  -- the restricted promises
  have hres : Definable2 V fun f g ↦ g = restr k f (insert y (sup p)) (sup p) :=
    definable_restr hkV (.var 1) (.var 0) (.const hsV) (.const h5)
  obtain ⟨Φ, hΦ, hΦc, hΦm⟩ := NoNewReals.exists_countable_image hres h8 h10 fun f hf ↦
    ⟨_, ⟨restr_mem hkV (trans h8 hf) hsV h5, rfl⟩, fun _ h ↦ h.2⟩
  have hΦp : Φ ⊆ proms V R k I := fun g hg ↦ by
    obtain ⟨hgV, f, hf, rfl⟩ := (hΦm g).mp hg
    obtain ⟨hfV, hfs, hfp⟩ := mem_proms.mp (h9 hf)
    refine mem_proms.mpr ⟨hgV, fun _ h ↦ hfs (restr_subset h), hfp.mono restr_subset ?_⟩
    obtain ⟨γ', hγ', h⟩ := hαb f hf
    have hγ1 := hO.isTransitive.mem_trans hγ' hα
    have hs : γ' ⊆ β₂ := fun _ h ↦ h12 (hαβ ((hO.mem hα).isTransitive _ hγ' h))
    refine (h y hy (hyl hγ1 hs)).mono fun a X hX haX hi ↦
      ⟨pair_mem_restr.mpr ⟨haX, fun ξ hξ hξp ↦ ?_⟩, trivial⟩
    rcases ZFSet.mem_insert_iff.mp hξ with rfl | hξ
    exacts [S.in_of_inside hX hi, (hξp hξ).elim]
  have hbb := inter_reals hb hb'
  have hWW := union_reals hW hW'
  refine ⟨cond V R k I (insert y (sup p)) β₃ Φ, mk_mem.mpr ⟨(mem_ctbl h1).mpr ⟨hsV, fun ξ hξ ↦ ?_,
    isCountableIn_insert hyV h5 h7⟩, hβ₃, (mem_ctbl S.proms_mem).mpr ⟨hΦ, hΦp, hΦc⟩, W ∪ W', hWW,
    b ∩ b', hbb, S.union hW hW' hbb (S.mono_right hW hbb hb
      (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hWb) (S.mono_right hW' hbb hb'
        (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hWb'), fun ξ hξ ↦ ?_, ?_⟩, ⟨?_, ?_, fun ξ hξ hn ↦ ?_,
          fun f hf ↦ ?_⟩, ?_, y, ?_, hyl hβ hββ⟩
  · rcases ZFSet.mem_insert_iff.mp hξ with rfl | hξ
    exacts [hy, h6 hξ]
  · rcases ZFSet.mem_insert_iff.mp hξ with rfl | hξ
    · exact S.up (S.in_of_inside hW' hyi) hWW fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
    · exact S.up (hWp ξ hξ) hWW fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  · have hp3 : ht p ⊆ β₃ := fun _ h ↦ h23 (h12 (hpβ h))
    exact S.within_inter (S.within_mono hBb hp3 h3) (S.within_mono hγb hγ3 hγ)
  · rw [sup_mk]
    exact fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  · rw [ht_mk]
    exact fun _ h ↦ h23 (h12 (hpβ h))
  · rw [sup_mk] at hξ
    rcases ZFSet.mem_insert_iff.mp hξ with rfl | hξ
    exacts [hyp, (hn hξ).elim]
  · rw [sup_mk, pro_mk]
    exact (hΦm _).mpr ⟨restr_mem hkV (trans h8 hf) hsV h5, f, hf, rfl⟩
  · rw [ht_mk]
    exact fun _ h ↦ h23 (hββ h)
  · rw [sup_mk]
    exact ZFSet.mem_insert _ _

/-! ### The free sequence -/

/-- **A criterion for free sequences.** -/
theorem isFreeSequenceOn (S : PointSetting V R k I) {L : Set ZFSet.{u}} {A B : ZFSet.{u}}
    (hA : ZFSet.IsFunc (aleph1In V) (reals V) A) (hB : ZFSet.IsFunc (aleph1In V) (reals V) B)
    (hR : ∀ ξ ∈ aleph1In V, ZFSet.pair (apply A ξ) (apply B ξ) ∈ R)
    (h : ∀ η ∈ aleph1In V, ∃ x ∈ aleph1In V, ∀ ξ ∈ aleph1In V,
      (ξ ⊆ η → In k x (apply B ξ)) ∧ (η ∈ ξ → In k x (apply A ξ))) :
    IsFreeSequenceOn L (aleph1In V) (reals V) ZFSet.omega R A B := by
  have hfin {s : ZFSet.{u}} (h : ∃ n ∈ ZFSet.omega.{u}, HasInjectionIn L s n) :
      Set.Finite {x | x ∈ s} := by
    obtain ⟨n, hn, f, -, hf, hi⟩ := h
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine CohenSymmetry.finite_relation ((Set.finite_lt_nat n).image zfNat.{u})
      (fun y x ↦ x ∈ s ∧ ZFSet.pair x y ∈ f) (fun y _ x x' h h' ↦ ?_) fun x hx ↦ ?_
    · exact hi x h.1 x' h'.1 y (ZFSet.pair_mem_prod.mp (hf.1 h.2)).2 h.2 h'.2
    · obtain ⟨y, hy, -⟩ := hf.2 x hx
      have hyn := (ZFSet.pair_mem_prod.mp (hf.1 hy)).2
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hyn)
      exact ⟨_, ⟨k, zfNat_mem_iff.mp hyn, rfl⟩, hx, hy⟩
  have hex {x : ZFSet.{u}} (hx : x ∈ aleph1In V) {L : Set ZFSet.{u}} (hL : L.Finite)
      {F : ZFSet.{u} → ZFSet.{u}} (hF : ∀ ξ ∈ L, In k x (F ξ)) :
      ∃ E, In k x E ∧ ∀ ξ ∈ L, E ⊆ F ξ := by
    induction L, hL using Set.Finite.induction_on with
    | empty => exact ⟨_, S.in_omega hx, fun _ h ↦ h.elim⟩
    | @insert y s _ _ ih =>
      obtain ⟨E, hE, h⟩ := ih fun ξ hξ ↦ hF ξ (.inr hξ)
      refine ⟨E ∩ F y, S.inter hE (hF y (.inl rfl)), fun ξ hξ z hz ↦ ?_⟩
      obtain ⟨hz, hz'⟩ := ZFSet.mem_inter.mp hz
      rcases hξ with rfl | hξ
      exacts [hz', h ξ hξ hz]
  have hp {F ξ : ZFSet.{u}} (hF : ZFSet.IsFunc (aleph1In V) (reals V) F) (hξ : ξ ∈ aleph1In V) :
      ZFSet.pair ξ (apply F ξ) ∈ F :=
    pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hξ)
  refine ⟨hA, hB, fun ξ hξ a _ b _ ha hb ↦ ?_, fun η hη s _ t _ hs ht hsη htη ↦ ?_⟩
  · rw [← apply_eq_of_mem (isFunction_of_isFunc hA) ha,
      ← apply_eq_of_mem (isFunction_of_isFunc hB) hb]
    exact hR ξ hξ
  obtain ⟨x, hx, hxs⟩ := h η hη
  obtain ⟨E, hE, hEs⟩ := hex hx (hfin hs.2) (F := apply B) fun ξ hξ ↦
    (hxs ξ (hs.1 hξ)).1 (hsη ξ hξ)
  obtain ⟨E', hE', hEt⟩ := hex hx (hfin ht.2) (F := apply A) fun ξ hξ ↦
    (hxs ξ (ht.1 hξ)).2 (htη ξ hξ)
  obtain ⟨n, hn⟩ := S.nonempty (S.inter hE hE')
  have hnω := sub_omega (S.in_reals (S.inter hE hE')).2 hn
  obtain ⟨hnE, hnE'⟩ := ZFSet.mem_inter.mp hn
  exact ⟨n, hnω, fun ξ hξ ↦ ⟨_, apply_mem_codomain hB (hs.1 hξ), hp hB (hs.1 hξ), hEs ξ hξ hnE⟩,
    fun ξ hξ ↦ ⟨_, apply_mem_codomain hA (ht.1 hξ), hp hA (ht.1 hξ), hEt ξ hξ hnE'⟩⟩

variable {N : CTM.{u}}

/-- **The free sequence.** If the poset preserves `ω₁`, then the relation has a free sequence in
the extension. -/
theorem hasFreeSequenceOver (S : PointSetting N.carrier R k I)
    (hC : Close N.carrier R k I) (hP : Pointed N.carrier R k I) {G : Set ZFSet.{u}}
    (hG : IsGeneric S.poset G)
    (hω : aleph1In (N.extend _ hG).carrier = aleph1In N.carrier) :
    HasFreeSequenceOver N.carrier (N.extend _ hG).carrier R := by
  have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := hsub (aleph1In_mem (M := N.carrier))
  have hO := isOrdinal_aleph1In (M := N.carrier)
  have hr := hsub (reals_mem (V := N.carrier))
  have hB := hsub S.seq_mem
  have hR := hsub S.rel_mem
  have hk := hsub S.filt_mem
  have hgL : genericSet S.poset G ∈ (N.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hgm {x} : x ∈ genericSet S.poset G ↔ x ∈ G := mem_genericSet hG.subset
  set g := genericSet S.poset G
  have hc {p} (hp : p ∈ G) : p ∈ conds N.carrier R k I := hG.subset hp
  have hht {p} (hp : p ∈ G) : ht p ∈ aleph1In N.carrier := (mem_conds (hc hp)).2.1
  have hsup {p ξ} (hp : p ∈ G) (h : ξ ∈ sup p) : ξ ∈ aleph1In N.carrier :=
    ((mem_ctbl aleph1In_mem).mp (mem_conds (hc hp)).1).2.1 h
  -- conditions of the generic filter with late points
  have hdense {β} (hβ : β ∈ aleph1In N.carrier) :
      ∃ q ∈ G, β ⊆ ht q ∧ ∃ y ∈ sup q, At I y β := by
    have hd : Definable1 N.carrier fun q ↦ (∀ x ∈ β, x ∈ ht q) ∧
        ∃ y ∈ sup q, ZFSet.pair y β ∈ I :=
      .and (.ball' (.const (trans aleph1In_mem hβ)) (.mem' (.var 0) (defTerm_ht (.var 1))))
        (.bex' (defTerm_sup (.var 0)) (.mem' (.pair (.var 0) (.const (trans aleph1In_mem hβ)))
          (.const S.seq_mem)))
    obtain ⟨q, hq, ⟨h2, h3⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem hd fun p hp _ ↦ by
      obtain ⟨q, hq, hqp, h2, h3⟩ := S.exists_extend hC hP hp hβ
      exact ⟨q, hq, S.le_iff.mpr ⟨hq, hp, hqp⟩, fun _ h ↦ h2 h, h3⟩
    exact ⟨q, hq, fun _ h ↦ h2 _ h, h3⟩
  -- a point of the generic filter belongs to `p` or contains its set
  have hdich {p q y} (hp : p ∈ G) (hq : q ∈ G) (hy : y ∈ sup q) :
      y ∈ sup p ∨ At I y (ht p) := by
    obtain ⟨r, -, hrp, hrq⟩ := hG.directed hp hq
    by_cases h : y ∈ sup p
    · exact .inl h
    · exact .inr ((S.le_iff.mp hrp).2.2.2.2.1 y ((S.le_iff.mp hrq).2.2.1 hy) h)
  -- the recursion
  let Z := ZFSet.prod (conds N.carrier R k I) (aleph1In N.carrier)
  have hZ : Z ∈ (N.extend _ hG).carrier := prod_mem (hsub S.conds_mem) h1
  let St (α r y : ZFSet.{u}) : Prop := (fst y ∈ g ∧ (∃ q ∈ g, snd y ∈ sup q) ∧
    ZFSet.pair (snd y) (ht (fst y)) ∈ I) ∧ ∀ v ∈ α, ∀ z ∈ Z, ZFSet.pair v z ∈ r →
      snd z ∈ sup (fst y) ∧ ZFSet.pair (snd y) (ht (fst z)) ∈ I
  have hSt : Definable3 (N.extend _ hG).carrier St := by
    have ha {n} : DefTerm (N.extend _ hG).carrier fun ρ : ℕ → ZFSet.{u} ↦
        ht (fst (ρ n)) := defTerm_ht (defTerm_fst (.var n))
    exact .and (.and (.mem' (defTerm_fst (.var 2)) (.const hgL)) (.and
      (.bex' (.const hgL) (.mem' (defTerm_snd (.var 3)) (defTerm_sup (.var 0))))
      (.mem' (.pair (defTerm_snd (.var 2)) ha) (.const hB))))
      (.ball' (.var 0) (.ball' (.const hZ) (.imp (.mem' (.pair (.var 1) (.var 0)) (.var 3))
        (.and (.mem' (defTerm_snd (.var 0)) (defTerm_sup (defTerm_fst (.var 4))))
          (.mem' (.pair (defTerm_snd (.var 4)) ha) (.const hB))))))
  have hz₀ : ZFSet.pair (cond N.carrier R k I ∅ ∅ ∅) ∅ ∈ Z :=
    ZFSet.pair_mem_prod.mpr ⟨S.one_mem, omega_subset_aleph1In ZFSet.omega_zero⟩
  obtain ⟨f, hf, hstep⟩ := exists_ord_seq_of_step h1 hO hZ hz₀ hSt fun α hα r hrL hrf hprev ↦ by
    have hrF := isFunction_of_isFunc hrf
    have hαc : IsCountableIn (N.extend _ hG).carrier α := isCountableIn_of_mem_aleph1In (hω ▸ hα)
    have hv {v} (hv : v ∈ α) := (hprev v hv).1
    have hsnd {v} (h : v ∈ α) : snd (apply r v) ∈ aleph1In N.carrier :=
      let ⟨q, hq, h⟩ := (hv h).2.1
      hsup (hgm.mp hq) h
    obtain ⟨β, hβ, hβb⟩ := exists_countable_bound (N := (N.extend _ hG).carrier)
      (R := fun v γ ↦ ¬ ZFSet.pair (snd (apply r v)) γ ∈ I) (trans h1 hα) hαc
      (.not (.mem' (.pair (defTerm_snd (defTerm_apply hrL (.var 0))) (.var 1))
        (.const hB))) fun v h ↦ by
          obtain ⟨W, hW, hi, b, hb, hWb, γ, hγ, hγb⟩ := hP _ (hsnd h)
          exact ⟨γ, hω.symm ▸ hγ, fun h' ↦
            S.not_in_of_far hWb (S.in_of_inside hW hi) (hγb _ (hsnd h) h')⟩
    rw [hω] at hβ
    obtain ⟨p, hp, hβp, -⟩ := hdense hβ
    obtain ⟨β', hβ', hβb'⟩ := exists_countable_bound (N := (N.extend _ hG).carrier)
      (R := fun v γ ↦ γ = ht (fst (apply r v))) (trans h1 hα) hαc
      (.eq' (.var 1) (defTerm_ht (defTerm_fst (defTerm_apply hrL (.var 0))))) fun v h ↦
        ⟨_, hω.symm ▸ hht (hgm.mp (hv h).1), rfl⟩
    rw [hω] at hβ'
    obtain ⟨δ, hδ, hβδ, hpδ⟩ := exists_common hβ' (hht hp)
    obtain ⟨q, hq, -, y, hy, hyB⟩ := hdense hδ
    refine ⟨ZFSet.pair p y, ZFSet.pair_mem_prod.mpr ⟨hc hp, hsup hq hy⟩, ?_, fun v h z _ hz ↦ ?_⟩
    · rw [fst_pair, snd_pair]
      exact ⟨hgm.mpr hp, ⟨q, hgm.mpr hq, hy⟩,
        S.at_le hpδ (hht hp) hyB⟩
    · obtain rfl := apply_eq_of_mem hrF hz
      rw [fst_pair, snd_pair]
      obtain ⟨hv₁, ⟨q', hq', hyq'⟩, -⟩ := hv h
      constructor
      · obtain ⟨γ, hγ, h'⟩ := hβb v h
        have hγ1 := hO.isTransitive.mem_trans hγ hβ
        exact (hdich hp (hgm.mp hq') hyq').resolve_right fun hi ↦ h' (S.at_le
          (fun _ h ↦ hβp ((hO.mem hβ).isTransitive _ hγ h)) hγ1 hi)
      · obtain ⟨γ, hγ, rfl⟩ := hβb' v h
        have h3 := hht (hgm.mp hv₁)
        exact S.at_le (fun _ h ↦ hβδ ((hO.mem hβ').isTransitive _ hγ h)) h3 hyB
  obtain ⟨hfL, hff⟩ := (mem_funsIn h1 hZ).mp hf
  have hfF := isFunction_of_isFunc hff
  have hfp {ξ} (hξ : ξ ∈ aleph1In N.carrier) : ZFSet.pair ξ (apply f ξ) ∈ f :=
    pair_apply_mem hfF ((dom_eq_of_isFunc hff).symm ▸ hξ)
  have hfG {ξ} (hξ : ξ ∈ aleph1In N.carrier) : fst (apply f ξ) ∈ G := hgm.mp (hstep ξ hξ).1.1
  have hlater {η ξ} (hη : η ∈ aleph1In N.carrier) (hξ : ξ ∈ η) :=
    have hξ' := hO.isTransitive.mem_trans hξ hη
    (hstep η hη).2 ξ hξ _ (apply_mem_codomain hff hξ') (pair_mem_restrict.mpr ⟨hfp hξ', hξ⟩)
  -- the pairs of far sets
  have hft {n} : DefTerm (N.extend _ hG).carrier fun ρ : ℕ → ZFSet.{u} ↦ fst (apply f (ρ n)) :=
    defTerm_fst (defTerm_apply hfL (.var n))
  obtain ⟨T, hT, hTf, hTs⟩ := exists_selector_of_definable (P := fun ξ t ↦
      ZFSet.pair (fst t) (snd t) ∈ R ∧ (∀ y ∈ sup (fst (apply f ξ)),
        ZFSet.pair y (fst t) ∈ k) ∧ ∀ y ∈ aleph1In N.carrier,
          ZFSet.pair y (ht (fst (apply f ξ))) ∈ I → ZFSet.pair y (snd t) ∈ k)
    h1 (prod_mem hr hr) (.and (.mem' (.pair (defTerm_fst (.var 1)) (defTerm_snd (.var 1)))
      (.const hR)) (.and (.ball' (defTerm_sup hft) (.mem' (.pair (.var 0) (defTerm_fst (.var 2)))
        (.const hk))) (.ball' (.const h1) (.imp (.mem' (.pair (.var 0) (defTerm_ht hft))
          (.const hB))
          (.mem' (.pair (.var 0) (defTerm_snd (.var 2))) (.const hk)))))) fun ξ hξ ↦ by
      obtain ⟨-, -, -, W, hW, b, hb, h2, h3, h4⟩ := mem_conds (hc (hfG hξ))
      exact ⟨ZFSet.pair W b, ZFSet.pair_mem_prod.mpr ⟨hW, hb⟩, by rwa [fst_pair, snd_pair],
        by rwa [fst_pair], by rwa [snd_pair]⟩
  have hTm {ξ} (hξ : ξ ∈ aleph1In N.carrier) :
      fst (apply T ξ) ∈ reals N.carrier ∧ snd (apply T ξ) ∈ reals N.carrier := by
    obtain ⟨W, hW, b, hb, h⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hTf hξ)
    rw [h, fst_pair, snd_pair]
    exact ⟨hW, hb⟩
  obtain ⟨F₁, hF₁, hFf₁, hFs₁⟩ := exists_selector_of_definable
    (P := fun ξ W ↦ W = fst (apply T ξ)) h1 hr
    (.eq' (.var 1) (defTerm_fst (defTerm_apply hT (.var 0)))) fun ξ hξ ↦ ⟨_, (hTm hξ).1, rfl⟩
  obtain ⟨F₂, hF₂, hFf₂, hFs₂⟩ := exists_selector_of_definable
    (P := fun ξ W ↦ W = snd (apply T ξ)) h1 hr
    (.eq' (.var 1) (defTerm_snd (defTerm_apply hT (.var 0)))) fun ξ hξ ↦ ⟨_, (hTm hξ).2, rfl⟩
  have hpt {η} (hη : η ∈ aleph1In N.carrier) : snd (apply f η) ∈ aleph1In N.carrier :=
    let ⟨q, hq, h⟩ := (hstep η hη).1.2.1
    hsup (hgm.mp hq) h
  refine ⟨F₁, hF₁, F₂, hF₂, S.isFreeSequenceOn hFf₁ hFf₂ (fun ξ hξ ↦ ?_) fun η hη ↦ ?_⟩
  · rw [hFs₁ ξ hξ, hFs₂ ξ hξ]
    exact (hTs ξ hξ).1
  refine ⟨_, hpt hη, fun ξ hξ ↦ ?_⟩
  refine ⟨fun hs ↦ ?_, fun hηξ ↦ ?_⟩
  · rw [hFs₂ ξ hξ]
    refine (hTs ξ hξ).2.2 _ (hpt hη) ?_
    rcases ZFSet.IsOrdinal.mem_trichotomous (hO.mem hξ) (hO.mem hη) with h | rfl | h
    · exact (hlater hη h).2
    · exact (hstep _ hη).1.2.2
    · exact (ZFSet.mem_irrefl _ (hs h)).elim
  · rw [hFs₁ ξ hξ]
    exact (hTs ξ hξ).2.1 _ (hlater hξ hηξ).1

end PointSetting

end TopologyByExample.Forcing.CompactPoints
