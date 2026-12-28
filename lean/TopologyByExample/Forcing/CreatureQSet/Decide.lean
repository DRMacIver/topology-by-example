/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Thin
public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.Sequence.Subtrees
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Model.Naturals
import TopologyByExample.Forcing.PartitionForcing.Different.Fusion

/-!
# Pure decision

Let `𝒟` be an open dense set of conditions. A condition whose sets of labels are big from the level
`l` on has a smaller one with the same nodes up to the level `l`, with sets of labels which are big
with an exponent smaller by one, and with a level all of whose nodes give conditions in `𝒟`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing PartitionForcing.Different

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace Params

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Params M} {T Y p t s A 𝒟 : ZFSet.{u}}
  {l n₀ : ℕ}

/-- **Gluing.** Conditions below the cones of nodes of the same length can be glued. -/
theorem IsTree.exists_glue (hp : D.IsTree p) (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V)
    (hY : Y ∈ V) (hpV : p ∈ V) (hAV : A ∈ V) (hA : A ⊆ p) (hAl : ∀ s ∈ A, lh s = l)
    (hne : ∃ s, s ∈ A) {𝓡 : ZFSet.{u} → ZFSet.{u} → Prop} (h𝓡 : Definable2 V 𝓡)
    (h : ∀ s ∈ A, ∃ r ∈ V, D.IsCond T Y r ∧ s ∈ r ∧ r ⊆ subtreeAt p s ∧ 𝓡 s r) :
    ∃ q ∈ V, D.IsCond T Y q ∧ q ⊆ p ∧ (∀ v ∈ q, l ≤ lh v → ∃ s ∈ A, s ⊆ v) ∧
      ∀ s ∈ A, s ∈ q ∧ D.IsCond T Y (subtreeAt q s) ∧ 𝓡 s (subtreeAt q s) := by
  have hCV := D.conds_mem hMV hT hY
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hAV hCV
    (P := fun s r ↦ s ∈ r ∧ r ⊆ subtreeAt p s ∧ 𝓡 s r) (by
      zfdef [h𝓡]
      exact .subtreeAt (.const hpV) (.var _)) fun s hs ↦ by
      obtain ⟨r, hrV, hr, h⟩ := h s hs
      exact ⟨r, (mem_conds_of_valid hMV hv).mpr ⟨hrV, hr⟩, h⟩
  have hfc {s : ZFSet.{u}} (hs : s ∈ A) : D.IsCond T Y (apply f s) :=
    ((mem_conds_of_valid hMV hv).mp (apply_mem_codomain hff hs)).2
  let q := ZFSet.sep (fun v ↦ ∃ s ∈ A, ∃ r ∈ D.conds V T Y, ZFSet.pair s r ∈ f ∧ v ∈ r) p
  have hqV : q ∈ V := sep_mem_of_definable (by zfdef) hpV
  have hq {v : ZFSet.{u}} : v ∈ q ↔ ∃ s ∈ A, v ∈ apply f s := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, s, hs, r, _, hsr, hv⟩ ↦ ⟨s, hs, ?_⟩, fun ⟨s, hs, hv⟩ ↦
      ⟨subtreeAt_subset ((hfs s hs).2.1 hv), s, hs, _, apply_mem_codomain hff hs,
        pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hs), hv⟩⟩
    rwa [apply_eq_of_mem (isFunction_of_isFunc hff) hsr]
  have hqs {s v : ZFSet.{u}} (hs : s ∈ A) (hsv : s ⊆ v) (hv : v ∈ q) : v ∈ apply f s := by
    obtain ⟨s', hs', hv'⟩ := hq.mp hv
    have hvp := subtreeAt_subset ((hfs s' hs').2.1 hv')
    have hvS := hp.seq hvp
    have hsS := hp.seq (hA hs)
    have hl := lh_mono hsS hvS hsv
    have hs'v := hp.sub_of_cone (hA hs') ((hfs s' hs').2.1 hv')
      (by rw [hAl s' hs', ← hAl s hs]; exact hl)
    have he : lh s' = lh s := (hAl s' hs').trans (hAl s hs).symm
    have : s' = s := eq_of_lh (hp.seq (hA hs')) hsS
      (sub_of_lh (hp.seq (hA hs')) hsS hvS hs'v hsv he.le) he.ge
    exact this ▸ hv'
  have hlab {s v : ZFSet.{u}} (hs : s ∈ A) (hsv : s ⊆ v) :
      nums (lab q v) = nums (lab (apply f s) v) :=
    Set.ext fun d ↦ by
      rw [mem_nums_lab, mem_nums_lab]
      exact ⟨hqs hs fun _ h ↦ subset_snoc _ _ (hsv h), fun h ↦ hq.mpr ⟨s, hs, h⟩⟩
  have hbelow {v : ZFSet.{u}} (hv : v ∈ q) (hl : l ≤ lh v) :
      ∃ s ∈ A, s ⊆ v ∧ v ∈ apply f s := by
    obtain ⟨s, hs, hv'⟩ := hq.mp hv
    exact ⟨s, hs, hp.sub_of_cone (hA hs) ((hfs s hs).2.1 hv') ((hAl s hs).trans_le hl), hv'⟩
  have hfin : {s | s ∈ A}.Finite := (D.finite_level l).subset fun s hs ↦ ⟨hp.sub (hA hs), hAl s hs⟩
  obtain ⟨B, hB⟩ := hfin.exists_finset_coe
  have hBA {s : ZFSet.{u}} : s ∈ B ↔ s ∈ A := by rw [← Finset.mem_coe, hB]; rfl
  have hmax {R : ZFSet.{u} → ℕ → Prop} (h : ∀ s ∈ A, ∃ k, R s k) :
      ∃ k, ∀ s ∈ A, ∃ k' ≤ k, R s k' := by
    choose! k hk using h
    exact ⟨B.sup k, fun s hs ↦ ⟨k s, Finset.le_sup (hBA.mpr hs), hk s hs⟩⟩
  have hcone {s : ZFSet.{u}} (hs : s ∈ A) : subtreeAt q s = apply f s := ZFSet.ext fun v ↦ by
    refine mem_subtreeAt.trans ⟨fun ⟨hvq, hv⟩ ↦ ?_, fun hv ↦ ⟨hq.mpr ⟨s, hs, hv⟩, ?_⟩⟩
    · rcases hv with hv | hv
      · exact (hfc hs).down s (hfs s hs).1 v (hp.seq (ZFSet.sep_subset hvq)) hv
      · exact hqs hs hv hvq
    · exact (mem_subtreeAt.mp ((hfs s hs).2.1 hv)).2
  refine ⟨q, hqV, ⟨fun v hv ↦ hp.sub (ZFSet.sep_subset hv), ?_, fun v hv w hw hwv ↦ ?_,
    fun v hv ↦ ?_, fun n ↦ ?_, fun α hα ↦ ?_⟩, ZFSet.sep_subset, fun v hv hl ↦ ?_, fun s hs ↦ ?_⟩
  · obtain ⟨s, hs⟩ := hne
    exact hq.mpr ⟨s, hs, (hfc hs).ne⟩
  · obtain ⟨s, hs, hv⟩ := hq.mp hv
    exact hq.mpr ⟨s, hs, (hfc hs).down v hv w hw hwv⟩
  · obtain ⟨s, hs, hv⟩ := hq.mp hv
    obtain ⟨d, hd⟩ := (hfc hs).next v hv
    exact ⟨d, hq.mpr ⟨s, hs, hd⟩⟩
  · obtain ⟨k, hk⟩ := hmax fun s hs ↦ (hfc hs).big n
    refine ⟨max k l, fun v hv hl hjT ↦ ?_⟩
    obtain ⟨s, hs, hsv, hv⟩ := hbelow hv (by omega)
    obtain ⟨k', hk', h⟩ := hk s hs
    exact hlab hs hsv ▸ h v hv (by omega) hjT
  · obtain ⟨k, hk⟩ := hmax fun s hs ↦ (hfc hs).right α hα
    refine ⟨max k l, fun v hv hl hjT ↦ ?_⟩
    obtain ⟨s, hs, hsv, hv⟩ := hbelow hv (by omega)
    obtain ⟨k', hk', h⟩ := hk s hs
    exact (h v hv (by omega) hjT).imp fun d hd ↦ ⟨hq.mpr ⟨s, hs, hd.1⟩, hd.2⟩
  · obtain ⟨s, hs, hsv, -⟩ := hbelow hv hl
    exact ⟨s, hs, hsv⟩
  · exact ⟨hq.mpr ⟨s, hs, (hfs s hs).1⟩, hcone hs ▸ hfc hs, hcone hs ▸ (hfs s hs).2.2⟩

/-- An open set of conditions of the model. -/
structure IsOpen (D : Params M) (V : Set ZFSet.{u}) (T Y 𝒟 : ZFSet.{u}) : Prop where
  mem : 𝒟 ∈ V
  cond : ∀ q ∈ 𝒟, D.IsCond T Y q
  mono : ∀ q ∈ 𝒟, ∀ r ∈ V, D.IsCond T Y r → r ⊆ q → r ∈ 𝒟

/-- An open dense set of conditions of the model. -/
structure OpenDense (D : Params M) (V : Set ZFSet.{u}) (T Y 𝒟 : ZFSet.{u}) : Prop where
  mem : 𝒟 ∈ V
  cond : ∀ q ∈ 𝒟, D.IsCond T Y q
  mono : ∀ q ∈ 𝒟, ∀ r ∈ V, D.IsCond T Y r → r ⊆ q → r ∈ 𝒟
  dense : ∀ p ∈ V, D.IsCond T Y p → ∃ q ∈ 𝒟, q ⊆ p

omit [TransitiveModel V] in
/-- Open dense sets are open. -/
theorem OpenDense.isOpen (h : D.OpenDense V T Y 𝒟) : D.IsOpen V T Y 𝒟 := ⟨h.mem, h.cond, h.mono⟩

/-- The sets of labels of `r` above `s` are big, and the nodes of some level above `s` give
conditions in `𝒟`. -/
structure Fronted (D : Params M) (T 𝒟 : ZFSet.{u}) (n₀ : ℕ) (s r : ZFSet.{u}) : Prop where
  big : ∀ v ∈ r, s ⊆ v → zfNat (lh v) ∈ T → D.BigAt (lh v) n₀ (nums (lab r v))
  front : ∃ L ≥ lh s, ∀ v ∈ r, lh v = L → subtreeAt r v ∈ 𝒟

/-- The definition of fronts in the model. -/
def FrontedOn (D : Params M) (T 𝒟 n s r : ZFSet.{u}) : Prop :=
  (∀ v ∈ r, s ⊆ v → dom v ∈ T → ZFSet.pair (dom v) (ZFSet.pair n (lab r v)) ∈ D.β) ∧
    ∃ L ∈ ZFSet.omega.{u}, dom s ⊆ L ∧ ∀ v ∈ r, dom v = L → subtreeAt r v ∈ 𝒟

theorem frontedOn_iff {r : ZFSet.{u}} (hr : D.IsTree r) (hs : s ∈ r) :
    FrontedOn D T 𝒟 (zfNat n₀) s r ↔ D.Fronted T 𝒟 n₀ s r := by
  have hsub {v : ZFSet.{u}} (hv : v ∈ r) : lab r v ⊆ zfNat (D.N (lh v)) := fun d hd ↦ by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hd).1
    exact zfNat_mem_iff.mpr (lt_of_lab hr.sub hv hd)
  have h1 : (∀ v ∈ r, s ⊆ v → dom v ∈ T →
      ZFSet.pair (dom v) (ZFSet.pair (zfNat n₀) (lab r v)) ∈ D.β) ↔
      ∀ v ∈ r, s ⊆ v → zfNat (lh v) ∈ T → D.BigAt (lh v) n₀ (nums (lab r v)) := by
    refine forall₂_congr fun v hv ↦ ?_
    rw [dom_eq (hr.seq hv), D.mem_β, and_iff_right (hsub hv)]
    rfl
  have h2 : (∃ L ∈ ZFSet.omega.{u}, dom s ⊆ L ∧ ∀ v ∈ r, dom v = L → subtreeAt r v ∈ 𝒟) ↔
      ∃ L ≥ lh s, ∀ v ∈ r, lh v = L → subtreeAt r v ∈ 𝒟 := by
    rw [exists_mem_omega]
    refine exists_congr fun L ↦ and_congr ?_ (forall₂_congr fun v hv ↦ ?_)
    · rw [dom_eq (hr.seq hs), zfNat_subset_iff]
    · rw [dom_eq (hr.seq hv), zfNat_injective.eq_iff]
  exact ⟨fun h ↦ ⟨h1.mp h.1, h2.mp h.2⟩, fun h ↦ ⟨h1.mpr h.big, h2.mpr h.front⟩⟩

private theorem definable_frontedOn (hMV : M ⊆ V) (hT : T ∈ V) (h𝒟 : 𝒟 ∈ V) :
    Definable2 V fun s r ↦ FrontedOn D T 𝒟 (zfNat n₀) s r := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hβ := hMV D.β_mem
  have hn := zfNat_mem (M := V) n₀
  unfold FrontedOn
  zfdef
  all_goals first | exact .lab (.var _) (.var _) | exact .subtreeAt (.var _) (.var _)

/-- The node `s` of `p` lies in a condition with a front in `𝒟`. -/
def Good (D : Params M) (V : Set ZFSet.{u}) (T Y 𝒟 p : ZFSet.{u}) (n₀ : ℕ) (s : ZFSet.{u}) : Prop :=
  ∃ r ∈ V, D.IsCond T Y r ∧ s ∈ r ∧ r ⊆ subtreeAt p s ∧ D.Fronted T 𝒟 n₀ s r

/-- Conditions with fronts can be glued. -/
theorem IsTree.glue_fronted (hp : D.IsTree p) (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V)
    (hY : Y ∈ V) (hpV : p ∈ V) (h𝒟 : D.IsOpen V T Y 𝒟) (hAV : A ∈ V) (hA : A ⊆ p)
    (hAl : ∀ s ∈ A, lh s = l) (hne : ∃ s, s ∈ A) (h : ∀ s ∈ A, D.Good V T Y 𝒟 p n₀ s) :
    ∃ q ∈ V, D.IsCond T Y q ∧ q ⊆ p ∧ (∀ v ∈ q, l ≤ lh v → ∃ s ∈ A, s ⊆ v) ∧ A ⊆ q ∧
      (∀ v ∈ q, l ≤ lh v → zfNat (lh v) ∈ T → D.BigAt (lh v) n₀ (nums (lab q v))) ∧
      ∃ L ≥ l, ∀ v ∈ q, lh v = L → subtreeAt q v ∈ 𝒟 := by
  obtain ⟨q, hqV, hq, hqp, hqA, hqs⟩ := hp.exists_glue hv hMV hT hY hpV hAV hA hAl hne
    (definable_frontedOn (D := D) (n₀ := n₀) hMV hT h𝒟.mem) fun s hs ↦ by
      obtain ⟨r, hrV, hr, hsr, hrs, hf⟩ := h s hs
      exact ⟨r, hrV, hr, hsr, hrs, (frontedOn_iff hr.tree hsr).mpr hf⟩
  have hfr {s} (hs : s ∈ A) : D.Fronted T 𝒟 n₀ s (subtreeAt q s) := by
    obtain ⟨hsq, hc, hf⟩ := hqs s hs
    exact (frontedOn_iff hc.tree (mem_subtreeAt.mpr ⟨hsq, .inl fun _ h ↦ h⟩)).mp hf
  refine ⟨q, hqV, hq, hqp, hqA, fun s hs ↦ (hqs s hs).1, fun v hv hl hjT ↦ ?_, ?_⟩
  · obtain ⟨s, hs, hsv⟩ := hqA v hv hl
    exact lab_cone (p := q) hsv ▸ (hfr hs).big v (mem_subtreeAt.mpr ⟨hv, .inr hsv⟩) hsv hjT
  have hfin : {s | s ∈ A}.Finite := (D.finite_level l).subset fun s hs ↦ ⟨hp.sub (hA hs), hAl s hs⟩
  obtain ⟨B, hB⟩ := hfin.exists_finset_coe
  have hBA {s : ZFSet.{u}} : s ∈ B ↔ s ∈ A := by rw [← Finset.mem_coe, hB]; rfl
  choose! k hk hkf using fun s hs ↦ (hfr (s := s) hs).front
  refine ⟨max l (B.sup k), le_max_left _ _, fun v hv hl ↦ ?_⟩
  obtain ⟨s, hs, hsv⟩ := hqA v hv (by omega)
  have hvS := hq.tree.seq hv
  have hsq := (hqs s hs).1
  obtain ⟨w, hw, hwv, hwl⟩ := exists_cut (n := k s) hvS
    (by have := Finset.le_sup (f := k) (hBA.mpr hs); omega)
  have hsw := sub_of_lh (hq.tree.seq hsq) hw hvS hsv hwv (by have := hk s hs; omega)
  have hwq := hq.down v hv w hw hwv
  refine h𝒟.mono _ (hkf s hs w (mem_subtreeAt.mpr ⟨hwq, .inr hsw⟩) hwl) _
    (subtreeAt_mem hqV (trans hqV hv))
    (hq.isCond_cone hv) fun x hx ↦ ?_
  obtain ⟨hxq, hx⟩ := mem_subtreeAt.mp hx
  have hxS := hq.tree.seq hxq
  have hcmp {a : ZFSet.{u}} (ha : a ∈ natSeqs.{u}) (hav : a ⊆ v) : x ⊆ a ∨ a ⊆ x := by
    rcases hx with hx | hx
    · exact finSeqs_prefix_linear hxS ha hvS hx hav
    · exact .inr fun _ h ↦ hx (hav h)
  exact mem_subtreeAt.mpr ⟨mem_subtreeAt.mpr ⟨hxq, hcmp (hq.tree.seq hsq) hsv⟩, hcmp hw hwv⟩

/-- A node is good if many successors are good. -/
theorem IsTree.good_of_succs (hp : D.IsTree p) (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V)
    (hY : Y ∈ V) (hpV : p ∈ V) (h𝒟 : D.IsOpen V T Y 𝒟) (ht : t ∈ p) {O : ZFSet.{u}}
    (hOV : O ∈ V) (hO : O ⊆ lab p t) (hne : ∃ x, x ∈ O)
    (hb : zfNat (lh t) ∈ T → D.BigAt (lh t) n₀ (nums O))
    (h : ∀ d ∈ nums O, D.Good V T Y 𝒟 p n₀ (snoc t (zfNat d))) : D.Good V T Y 𝒟 p n₀ t := by
  have htV := trans hpV ht
  have htS := hp.seq ht
  let A := ZFSet.sep (fun s ↦ ∃ d ∈ O, s = snoc t d) p
  have hAV : A ∈ V := by
    refine sep_mem_of_definable ?_ hpV
    zfdef [definable_snoc]
  have hAd {s : ZFSet.{u}} : s ∈ A ↔ ∃ d ∈ nums O, s = snoc t (zfNat d) := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, d, hd, rfl⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp (hO hd)).1
      exact ⟨k, hd, rfl⟩
    · rintro ⟨d, hd, rfl⟩
      exact ⟨mem_nums_lab.mp (hO hd), _, hd, rfl⟩
  obtain ⟨q, hqV, hq, hqp, hqA, hAq, hqb, L, hL, hf⟩ := hp.glue_fronted (l := lh t + 1) (n₀ := n₀)
    hv hMV hT hY hpV h𝒟 hAV ZFSet.sep_subset (fun s hs ↦ by
      obtain ⟨d, -, rfl⟩ := hAd.mp hs
      exact lh_snoc htS d) (by
      obtain ⟨x, hx⟩ := hne
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp (hO hx)).1
      exact ⟨_, hAd.mpr ⟨k, hx, rfl⟩⟩) fun s hs ↦ by
      obtain ⟨d, hd, rfl⟩ := hAd.mp hs
      exact h d hd
  have htq : t ∈ q := by
    obtain ⟨x, hx⟩ := hne
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp (hO hx)).1
    exact hq.down _ (hAq (hAd.mpr ⟨k, hx, rfl⟩)) t htS (subset_snoc _ _)
  have hlabt : nums (lab q t) = nums O := Set.ext fun d ↦ by
    rw [mem_nums_lab]
    refine ⟨fun hd ↦ ?_, fun hd ↦ hAq (hAd.mpr ⟨d, hd, rfl⟩)⟩
    obtain ⟨s, hs, hsd⟩ := hqA _ hd (lh_snoc htS d).ge
    obtain ⟨k, hk, rfl⟩ := hAd.mp hs
    have := eq_of_lh (snoc_mem_finSeqs htS (zfNat_mem_omega k))
      (snoc_mem_finSeqs htS (zfNat_mem_omega d)) hsd (by rw [lh_snoc htS, lh_snoc htS])
    exact ((snoc_eq_iff htS htS).mp this).2 ▸ hk
  refine ⟨q, hqV, hq, htq, fun v hvq ↦ mem_subtreeAt.mpr ⟨hqp hvq, ?_⟩, fun v hvq htv hjT ↦ ?_, L,
    by omega, hf⟩
  · have hvS := hp.seq (hqp hvq)
    by_cases hl : lh t + 1 ≤ lh v
    · obtain ⟨s, hs, hsv⟩ := hqA v hvq hl
      obtain ⟨k, hk, rfl⟩ := hAd.mp hs
      exact .inr fun _ h ↦ hsv (subset_snoc _ _ h)
    · obtain ⟨w, hw, hvw, hwl⟩ := hq.tree.exists_above hvq (n := lh t + 1) (by omega)
      obtain ⟨s, hs, hsw⟩ := hqA w hw hwl.ge
      obtain ⟨k, hk, rfl⟩ := hAd.mp hs
      exact .inl (sub_of_lh hvS htS (hp.seq (hqp hw)) hvw (fun _ h ↦ hsw (subset_snoc _ _ h))
        (by omega))
  · have hvS := hp.seq (hqp hvq)
    have := lh_mono htS hvS htv
    by_cases hl : lh t + 1 ≤ lh v
    · exact hqb v hvq hl hjT
    · obtain rfl : t = v := eq_of_lh htS hvS htv (by omega)
      exact hlabt ▸ hb hjT

/-- If a late node of a condition with big sets of labels is not good, then a smaller condition has
no good nodes above it. -/
theorem IsCond.exists_bad (hp : D.IsCond T Y p) (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V)
    (hY : Y ∈ V) (hpV : p ∈ V) (h𝒟 : D.IsOpen V T Y 𝒟)
    (hb : ∀ t ∈ p, l ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) (n₀ + 1) (nums (lab p t)))
    (hs : s ∈ p) (hsl : l ≤ lh s) (hbad : ¬D.Good V T Y 𝒟 p n₀ s) :
    ∃ q ∈ V, D.IsCond T Y q ∧ q ⊆ subtreeAt p s ∧ ∀ t ∈ q,
    lh s ≤ lh t → ¬D.Good V T Y 𝒟 p n₀ t := by
  classical
  have hsV := trans hpV hs
  have hpt := hp.tree
  have hCV := D.conds_mem hMV hT hY
  -- The nodes which are not good.
  let B := ZFSet.sep (fun t ↦ ¬∃ r ∈ D.conds V T Y, t ∈ r ∧ r ⊆ subtreeAt p t ∧
    FrontedOn D T 𝒟 (zfNat n₀) t r) p
  have hBV : B ∈ V := by
    refine sep_mem_of_definable ?_ hpV
    zfdef [definable_frontedOn (D := D) (n₀ := n₀) hMV hT h𝒟.mem]
    exact .subtreeAt (.const hpV) (.var _)
  have hB {t : ZFSet.{u}} : t ∈ B ↔ t ∈ p ∧ ¬D.Good V T Y 𝒟 p n₀ t := by
    refine ZFSet.mem_sep.trans (and_congr_right fun ht ↦ not_congr
      ⟨fun ⟨r, hr, htr, hrt, hf⟩ ↦ ?_, fun ⟨r, hrV, hr, htr, hrt, hf⟩ ↦ ?_⟩)
    · obtain ⟨hrV, hr⟩ := (mem_conds_of_valid hMV hv).mp hr
      exact ⟨r, hrV, hr, htr, hrt, (frontedOn_iff hr.tree htr).mp hf⟩
    · exact ⟨r, (mem_conds_of_valid hMV hv).mpr ⟨hrV, hr⟩, htr, hrt,
        (frontedOn_iff hr.tree htr).mpr hf⟩
  have hc := hp.isCond_cone hs
  have hcV : subtreeAt p s ∈ V := subtreeAt_mem hpV hsV
  have hsub {t : ZFSet.{u}} (ht : t ∈ subtreeAt p s) (hl : lh s ≤ lh t) := hpt.sub_of_cone hs ht hl
  have hn1 (j : ℕ) (O : Set ℕ) : D.rightOn Y ∅ j O = O :=
    Set.ext fun d ↦ and_iff_left fun α hα ↦ (ZFSet.notMem_empty α hα).elim
  obtain ⟨q, hqV, hq, hqp, hql, hqB⟩ := hc.exists_thin (l := lh s) (n₀ := n₀) (a := ∅)
    (𝓗 := fun t O ↦ t ∈ B → ∀ d ∈ O, snoc t d ∈ B) hv hMV hT hY hcV (empty_mem V)
    (ZFSet.empty_subset _) (by simp) (by
      zfdef [definable_snoc]
      exact snoc_mem_model) (fun t ht hl hjT ↦ by
      rw [hn1, lab_cone (hsub ht hl)]
      exact (hb t (subtreeAt_subset ht) (hsl.trans hl) hjT).hasBig)
        (fun t ht hl hjT O hOV hO hne ↦ by
      refine ⟨O, fun _ h ↦ h, hne, fun htB d hd ↦ ?_⟩
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp (hO hd)).1
      have hdp := subtreeAt_subset (mem_nums_lab.mp (hO hd))
      refine hB.mpr ⟨hdp, fun hg ↦ (hB.mp htB).2 ?_⟩
      have h1 : ({zfNat d} : ZFSet.{u}) ∈ V := singleton_mem (zfNat_mem d)
      refine hpt.good_of_succs hv hMV hT hY hpV h𝒟 (subtreeAt_subset ht) h1 (fun x hx ↦ ?_)
        ⟨_, ZFSet.mem_singleton.mpr rfl⟩ (fun h ↦ (hjT h).elim) fun k hk ↦ ?_
      · exact ZFSet.mem_singleton.mp hx ▸ ZFSet.mem_sep.mpr ⟨zfNat_mem_omega d, hdp⟩
      · obtain rfl := zfNat_injective (ZFSet.mem_singleton.mp hk)
        exact hg) fun t ht hl hjT m hm O hOV hO hOb ↦ by
      have htp := subtreeAt_subset ht
      have hC := Num.add_two_le_C (lh t)
      by_cases htB : t ∈ B
      swap
      · exact ⟨O, fun _ h ↦ h, hOb.mono (by omega), fun h ↦ (htB h).elim⟩
      obtain ⟨i, hi, O', hO', hOb'⟩ := hOb.colour
        (fun i ↦ {d | i = 0 ↔ D.Good V T Y 𝒟 p n₀ (snoc t (zfNat d))}) fun d _ ↦ by
          by_cases hg : D.Good V T Y 𝒟 p n₀ (snoc t (zfNat d))
          · exact ⟨0, by omega, iff_of_true rfl hg⟩
          · exact ⟨1, by omega, iff_of_false one_ne_zero hg⟩
      let O₁ := ZFSet.sep (fun d ↦ ∃ k ∈ O', d = zfNat k) O
      have hO₁ : nums O₁ = O' := Set.ext fun d ↦ ZFSet.mem_sep.trans
        ⟨fun ⟨_, k, hk, he⟩ ↦ zfNat_injective he ▸ hk, fun hd ↦ ⟨(hO' hd).1, d, hd, rfl⟩⟩
      have hO₁O : O₁ ⊆ O := ZFSet.sep_subset
      have hOω : O ⊆ ZFSet.omega := fun _ hx ↦ (ZFSet.mem_sep.mp (hO hx)).1
      refine ⟨O₁, hO₁O, hO₁ ▸ hOb', fun _ d hd ↦ ?_⟩
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp (hOω (hO₁O hd))
      have hdO : d ∈ O' := hO₁ ▸ (hd : d ∈ nums O₁)
      refine hB.mpr ⟨subtreeAt_subset (mem_nums_lab.mp (hO (hO₁O hd))), fun hg ↦ (hB.mp htB).2 ?_⟩
      have hi0 : i = 0 := (hO' hdO).2.mpr hg
      have hfin : {x | x ∈ O₁}.Finite := by
        refine ((Set.finite_lt_nat (D.N (lh t))).image zfNat).subset fun x hx ↦ ?_
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hOω (hO₁O hx))
        exact ⟨k, lt_of_lab hc.sub ht (hO (hO₁O hx)), rfl⟩
      obtain ⟨O₂, hO₂V, hO₂⟩ := finite_mem hfin fun x hx ↦ trans hOV (hO₁O hx)
      have hO₁V : O₁ ∈ V := (ZFSet.ext hO₂ : O₂ = O₁) ▸ hO₂V
      refine hpt.good_of_succs hv hMV hT hY hpV h𝒟 htp hO₁V (fun x hx ↦ ?_) ⟨_, hd⟩
        (fun _ ↦ hO₁ ▸ hOb'.mono hm) fun k hk ↦ ?_
      · obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp (hO (hO₁O hx))
        exact ZFSet.mem_sep.mpr ⟨h1, subtreeAt_subset h2⟩
      · exact (hO' (hO₁ ▸ hk : k ∈ O')).2.mp hi0
  -- All nodes above `s` in the thinner condition are bad.
  have hsq : s ∈ q := hql s (mem_subtreeAt.mpr ⟨hs, .inl fun _ h ↦ h⟩) le_rfl
  have hall : ∀ t ∈ q, lh s ≤ lh t → t ∈ B := by
    refine hq.tree.induction (fun h ↦ ?_) fun t ht d hd ih hl ↦ ?_
    · have : (∅ : ZFSet.{u}) = s := eq_of_lh empty_mem_finSeqs_omega (hpt.seq hs)
        (ZFSet.empty_subset _) h
      exact this ▸ hB.mpr ⟨hs, hbad⟩
    · have htS := hq.tree.seq ht
      by_cases hl' : lh s ≤ lh t
      · exact (hqB t ht hl').1 (ih hl') _ (mem_nums_lab.mpr hd)
      · have hd' := hqp hd
        have := eq_of_lh (hpt.seq hs) (hq.tree.seq hd) (hsub hd' hl)
          (by rw [lh_snoc htS]; omega)
        exact this ▸ hB.mpr ⟨hs, hbad⟩
  exact ⟨q, hqV, hq, hqp, fun t ht hl ↦ (hB.mp (hall t ht hl)).2⟩

/-- Late nodes of a condition in `𝒟` are good. -/
theorem IsOpen.exists_good (h𝒟 : D.IsOpen V T Y 𝒟) {r : ZFSet.{u}} (hr𝒟 : r ∈ 𝒟) (hrp : r ⊆ p)
    (n₀ k₀ : ℕ) : ∃ v ∈ r, k₀ ≤ lh v ∧ D.Good V T Y 𝒟 p n₀ v := by
  have hr := h𝒟.cond r hr𝒟
  have hrV := trans h𝒟.mem hr𝒟
  obtain ⟨k, hk⟩ := hr.big n₀
  obtain ⟨v, hvr, -, hvl⟩ := hr.tree.exists_above hr.ne (n := max k k₀)
    (by rw [lh_empty]; omega)
  refine ⟨v, hvr, by omega, subtreeAt r v, subtreeAt_mem hrV (trans hrV hvr), hr.isCond_cone hvr,
    mem_subtreeAt.mpr ⟨hvr, .inl fun _ h ↦ h⟩, fun x hx ↦ mem_subtreeAt.mpr
      ⟨hrp (subtreeAt_subset hx), (mem_subtreeAt.mp hx).2⟩, fun w hw hvw hjT ↦ ?_,
    lh v, le_rfl, fun w hw hwl ↦ ?_⟩
  · have hwr := subtreeAt_subset hw
    have := lh_mono (hr.tree.seq hvr) (hr.tree.seq hwr) hvw
    rw [lab_cone hvw]
    exact hk w hwr (by omega) hjT
  · have hwr := subtreeAt_subset hw
    have : v = w := eq_of_lh (hr.tree.seq hvr) (hr.tree.seq hwr)
      (hr.tree.sub_of_cone hvr hw hwl.ge) hwl.le
    subst this
    exact h𝒟.mono r hr𝒟 _ (subtreeAt_mem (subtreeAt_mem hrV (trans hrV hvr)) (trans hrV hvr))
      ((hr.isCond_cone hvr).isCond_cone hw) fun _ hx ↦ subtreeAt_subset (subtreeAt_subset hx)

/-- All late nodes of a condition with big sets of labels are good. -/
theorem IsCond.good (hp : D.IsCond T Y p) (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V)
    (hY : Y ∈ V) (hpV : p ∈ V) (h𝒟 : D.OpenDense V T Y 𝒟)
    (hb : ∀ t ∈ p, l ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) (n₀ + 1) (nums (lab p t)))
    (hs : s ∈ p) (hsl : l ≤ lh s) : D.Good V T Y 𝒟 p n₀ s := by
  by_contra hbad
  obtain ⟨q, hqV, hq, hqp, hall⟩ := hp.exists_bad hv hMV hT hY hpV h𝒟.isOpen hb hs hsl hbad
  obtain ⟨r, hr𝒟, hrq⟩ := h𝒟.dense q hqV hq
  obtain ⟨v, hv, hl, h⟩ :=
    h𝒟.isOpen.exists_good hr𝒟 (fun _ h ↦ subtreeAt_subset (hqp (hrq h))) n₀ (lh s)
  exact hall v (hrq hv) hl h

/-- If all nodes of some level are good, then a smaller condition with the same nodes up to this
level has a level all of whose nodes give conditions in `𝒟`. -/
theorem IsCond.exists_decide_of_good (hp : D.IsCond T Y p) (hv : D.Valid V) (hMV : M ⊆ V)
    (hT : T ∈ V) (hY : Y ∈ V) (hpV : p ∈ V) (h𝒟 : D.IsOpen V T Y 𝒟)
    (hg : ∀ s ∈ p, lh s = l → D.Good V T Y 𝒟 p n₀ s) :
    ∃ q ∈ V, D.IsCond T Y q ∧ q ⊆ p ∧ (∀ t ∈ p, lh t ≤ l → t ∈ q) ∧
      (∀ t ∈ q, l ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) n₀ (nums (lab q t))) ∧
      ∃ L ≥ l, ∀ v ∈ q, lh v = L → subtreeAt q v ∈ 𝒟 := by
  have hlV := zfNat_mem (M := V) l
  let A := ZFSet.sep (fun s ↦ dom s = zfNat l) p
  have hAV : A ∈ V := sep_mem_of_definable (by zfdef) hpV
  have hA {s : ZFSet.{u}} : s ∈ A ↔ s ∈ p ∧ lh s = l :=
    ZFSet.mem_sep.trans (and_congr_right fun hs ↦ by
      rw [dom_eq (hp.tree.seq hs), zfNat_injective.eq_iff])
  obtain ⟨q, hqV, hq, hqp, -, hAq, hqb, hf⟩ := hp.tree.glue_fronted (n₀ := n₀) hv hMV hT hY hpV h𝒟
    hAV ZFSet.sep_subset (fun s hs ↦ (hA.mp hs).2) (by
      obtain ⟨v, hv, -, hl⟩ := hp.tree.exists_above hp.ne (n := l) (by rw [lh_empty]; omega)
      exact ⟨v, hA.mpr ⟨hv, hl⟩⟩) fun s hs ↦
      hg s (hA.mp hs).1 (hA.mp hs).2
  refine ⟨q, hqV, hq, hqp, fun t ht hl ↦ ?_, hqb, hf⟩
  obtain ⟨v, hv, htv, hvl⟩ := hp.tree.exists_above ht hl
  exact hq.down v (hAq (hA.mpr ⟨hv, hvl⟩)) t (hp.tree.seq ht) htv

/-- **Pure decision.** A condition with big sets of labels from the level `l` on has a smaller one
with the same nodes up to this level, and a level all of whose nodes give conditions in `𝒟`. -/
theorem IsCond.exists_decide (hp : D.IsCond T Y p) (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V)
    (hY : Y ∈ V) (hpV : p ∈ V) (h𝒟 : D.OpenDense V T Y 𝒟)
    (hb : ∀ t ∈ p, l ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) (n₀ + 1) (nums (lab p t))) :
    ∃ q ∈ V, D.IsCond T Y q ∧ q ⊆ p ∧ (∀ t ∈ p, lh t ≤ l → t ∈ q) ∧
      (∀ t ∈ q, l ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) n₀ (nums (lab q t))) ∧
      ∃ L ≥ l, ∀ v ∈ q, lh v = L → subtreeAt q v ∈ 𝒟 :=
  hp.exists_decide_of_good hv hMV hT hY hpV h𝒟.isOpen fun _ hs hl ↦
    hp.good hv hMV hT hY hpV h𝒟 hb hs hl.ge

end Params

end TopologyByExample.Forcing.CreatureQSet
