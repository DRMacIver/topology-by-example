/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import Mathlib.Order.CompleteLattice.PiLex

/-!
# Resolution of TBE-OP-1815

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Cardinal Topology Filter TopologyByExample.OpenProblems.Opit2Ch01To17

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1815

abbrev I := unitInterval

instance : Fact ((0:ℝ) ≤ 1) := ⟨zero_le_one⟩

abbrev X : Type := Lex (ℕ → I)

instance : TopologicalSpace X := Preorder.topology X
instance : OrderTopology X := ⟨rfl⟩

theorem lt_iff {x y : X} : x < y ↔ ∃ i, (∀ j < i, x j = y j) ∧ x i < y i := Iff.rfl

/-- The point `(s 0, …, s (n-1), c, t 0, t 1, …)`. -/
def pref (s : ℕ → I) (n : ℕ) (c : I) (t : ℕ → I) : X :=
  toLex fun i => if i < n then s i else if i = n then c else t (i - n - 1)

variable {s : ℕ → I} {n i : ℕ} {c : I} {t : ℕ → I}

theorem pref_lt_apply (h : i < n) : pref s n c t i = s i := by simp [pref, h]
theorem pref_n : pref s n c t n = c := by simp [pref]
theorem pref_gt (h : n < i) : pref s n c t i = t (i - n - 1) := by
  simp [pref, not_lt.2 h.le, h.ne']

theorem lt_pref {a : X} (hs : ∀ i < n, s i = a i) (hc : a n < c) : a < pref s n c t :=
  lt_iff.2 ⟨n, fun i hi => by rw [pref_lt_apply hi, hs i hi], by rw [pref_n]; exact hc⟩

theorem pref_lt {b : X} (hs : ∀ i < n, s i = b i) (hc : c < b n) : pref s n c t < b :=
  lt_iff.2 ⟨n, fun i hi => by rw [pref_lt_apply hi, hs i hi], by rw [pref_n]; exact hc⟩

instance : Nontrivial X := ⟨⟨toLex (fun _ => 0), toLex (fun _ => 1), fun h => by
  have := congrArg (fun z : X => (z 0 : ℝ)) h
  simp at this⟩⟩

theorem exists_Ioo_subset {U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ a b, a < b ∧ Ioo a b ⊆ U := by
  by_cases h : x = ⊤
  · subst h
    have hlt : (⊥ : X) < ⊤ := bot_lt_top
    obtain ⟨l, hl, hsub⟩ :=
      (mem_nhdsLE_iff_exists_Ioc_subset' hlt).1 (mem_nhdsWithin_of_mem_nhds (hU.mem_nhds hx))
    exact ⟨l, ⊤, hl, Ioo_subset_Ioc_self.trans hsub⟩
  · have hlt : x < ⊤ := lt_top_iff_ne_top.2 h
    obtain ⟨u, hu, hsub⟩ :=
      (mem_nhdsGE_iff_exists_Ico_subset' hlt).1 (mem_nhdsWithin_of_mem_nhds (hU.mem_nhds hx))
    exact ⟨x, u, hu, Ioo_subset_Ico_self.trans hsub⟩

theorem crowded : IsCrowded X := by
  intro x hx
  obtain ⟨a, b, hab, hsub⟩ := exists_Ioo_subset hx (mem_singleton x)
  obtain ⟨c, hac, hcb⟩ := exists_between hab
  obtain ⟨d, had, hdc⟩ := exists_between hac
  have h1 := hsub ⟨hac, hcb⟩
  have h2 := hsub ⟨had, hdc.trans hcb⟩
  rw [mem_singleton_iff] at h1 h2
  exact lt_irrefl _ (h1 ▸ h2 ▸ hdc)

/-! ### A countable dense subset of the unit interval -/

noncomputable def Dset : Set I := (TopologicalSpace.exists_countable_dense I).choose
theorem Dset_countable : Dset.Countable := (TopologicalSpace.exists_countable_dense I).choose_spec.1
theorem Dset_dense : Dense Dset := (TopologicalSpace.exists_countable_dense I).choose_spec.2

instance : Countable Dset := Dset_countable.to_subtype

/-! ### First countability -/

instance nhdsGE_cg (x : X) : (𝓝[≥] x).IsCountablyGenerated := by
  by_cases h : x = ⊤
  · subst h; rw [Ici_top, nhdsWithin_singleton]; infer_instance
  · have hlt : x < ⊤ := lt_top_iff_ne_top.2 h
    have hb' : (𝓝[≥] x).HasBasis (fun k : ℕ × Dset => x < pref x k.1 k.2 0)
        (fun k => Ico x (pref x k.1 k.2 0)) := by
      refine (nhdsGE_basis_of_exists_gt ⟨⊤, hlt⟩).to_hasBasis (fun u hu => ?_)
        (fun k hk => ⟨_, hk, subset_rfl⟩)
      obtain ⟨j, hj, hju⟩ := lt_iff.1 hu
      obtain ⟨q, hq, hqI⟩ := Dset_dense.exists_between hju
      exact ⟨(j, ⟨q, hq⟩), lt_pref (fun i _ => rfl) hqI.1,
        Ico_subset_Ico_right (pref_lt (fun i hi => hj i hi) hqI.2).le⟩
    exact hb'.isCountablyGenerated

instance nhdsLE_cg (x : X) : (𝓝[≤] x).IsCountablyGenerated := by
  by_cases h : x = ⊥
  · subst h; rw [Iic_bot, nhdsWithin_singleton]; infer_instance
  · have hlt : ⊥ < x := bot_lt_iff_ne_bot.2 h
    have hb' : (𝓝[≤] x).HasBasis (fun k : ℕ × Dset => pref x k.1 k.2 1 < x)
        (fun k => Ioc (pref x k.1 k.2 1) x) := by
      refine (nhdsLE_basis_of_exists_lt ⟨⊥, hlt⟩).to_hasBasis (fun u hu => ?_)
        (fun k hk => ⟨_, hk, subset_rfl⟩)
      obtain ⟨j, hj, hju⟩ := lt_iff.1 hu
      obtain ⟨q, hq, hqI⟩ := Dset_dense.exists_between hju
      exact ⟨(j, ⟨q, hq⟩), pref_lt (fun i _ => rfl) hqI.2,
        Ioc_subset_Ioc_left (lt_pref (fun i hi => (hj i hi).symm) hqI.1).le⟩
    exact hb'.isCountablyGenerated

instance : FirstCountableTopology X :=
  ⟨fun x => by rw [← nhdsLE_sup_nhdsGE]; infer_instance⟩

/-! ### Cells -/

abbrev V : Type := ℕ → (Dsetᶜ : Set I)

abbrev K : Type := {k : ℕ × (ℕ → I) × Dset // ∀ i, k.1 ≤ i → k.2.1 i = 0}

def p (k : K) (v : V) : X := pref k.val.2.1 k.val.1 k.val.2.2 (fun i => (v i : I))

theorem p_inj {k k' : K} {v v' : V} (h : p k v = p k' v') : k = k' ∧ v = v' := by
  obtain ⟨⟨n, s, q⟩, hk⟩ := k
  obtain ⟨⟨n', s', q'⟩, hk'⟩ := k'
  have key : ∀ i, pref s n q (fun i => (v i : I)) i = pref s' n' q' (fun i => (v' i : I)) i :=
    fun i => congrArg (fun z : X => z i) h
  have hn : n = n' := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · have := key n'
      rw [pref_gt hlt, pref_n] at this
      exact (v (n' - n - 1)).property (this ▸ q'.property)
    · have := key n
      rw [pref_gt hlt, pref_n] at this
      exact (v' (n - n' - 1)).property (this ▸ q.property)
  subst hn
  have hs : s = s' := funext fun i => by
    rcases lt_or_ge i n with hi | hi
    · have := key i; rwa [pref_lt_apply hi, pref_lt_apply hi] at this
    · exact (hk i hi).trans (hk' i hi).symm
  have hq : q = q' := Subtype.ext (by have := key n; rwa [pref_n, pref_n] at this)
  have hv : v = v' := funext fun m => Subtype.ext (by
    have := key (n + 1 + m)
    rwa [pref_gt (by omega), pref_gt (by omega), show n + 1 + m - n - 1 = m by omega] at this)
  subst hs hq hv
  exact ⟨rfl, rfl⟩

theorem cell {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) : ∃ k : K, ∀ v, p k v ∈ U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨a, b, hab, hsub⟩ := exists_Ioo_subset hU hx
  obtain ⟨j, hj, hjl⟩ := lt_iff.1 hab
  obtain ⟨q, hq, hqI⟩ := Dset_dense.exists_between hjl
  refine ⟨⟨(j, fun i => if i < j then a i else 0, ⟨q, hq⟩), fun i hi => by simp [not_lt.2 hi]⟩,
    fun v => hsub ⟨lt_pref (fun i hi => by simp [hi]) hqI.1,
      pref_lt (fun i hi => by simp [hi, hj i hi]) hqI.2⟩⟩

/-! ### Small sets are nowhere dense -/

theorem nowhereDense_of_lt (A : Set X) (hA : #A < 𝔠) : IsNowhereDense A := by
  by_contra hne
  rw [IsNowhereDense, ← ne_eq, ne_empty_iff_nonempty] at hne
  obtain ⟨x, hx⟩ := hne
  obtain ⟨a, b, hab, hsub⟩ := exists_Ioo_subset isOpen_interior hx
  obtain ⟨j, hj, hjl⟩ := lt_iff.1 hab
  have hmeet : ∀ c : Ioo (a j) (b j), ∃ y ∈ A,
      pref (ofLex a) j c (fun _ => 0) < y ∧ y < pref (ofLex a) j c (fun _ => 1) := by
    intro c
    have hlohi : pref (ofLex a) j c (fun _ => 0) < pref (ofLex a) j c (fun _ => 1) := by
      refine lt_iff.2 ⟨j + 1, fun i hi => ?_, ?_⟩
      · rcases lt_or_eq_of_le (Nat.lt_succ_iff.1 hi) with h | h
        · rw [pref_lt_apply h, pref_lt_apply h]
        · subst h; rw [pref_n, pref_n]
      · rw [pref_gt (by omega), pref_gt (by omega)]
        exact Subtype.mk_lt_mk.2 zero_lt_one
    obtain ⟨m, hm1, hm2⟩ := exists_between hlohi
    have hm : m ∈ closure A := interior_subset (hsub
      ⟨(lt_pref (fun _ _ => rfl) c.property.1).trans hm1,
        hm2.trans (pref_lt (fun i hi => hj i hi) c.property.2)⟩)
    obtain ⟨y, ⟨hy1, hy2⟩, hyA⟩ := mem_closure_iff.1 hm (Ioo _ _) isOpen_Ioo ⟨hm1, hm2⟩
    exact ⟨y, hyA, hy1, hy2⟩
  choose g hgA hg1 hg2 using hmeet
  have hmono : StrictMono g := by
    intro c c' hcc'
    have : pref (ofLex a) j c (fun _ => 1) < pref (ofLex a) j c' (fun _ => 0) :=
      lt_iff.2 ⟨j, fun i hi => by rw [pref_lt_apply hi, pref_lt_apply hi], by
        rw [pref_n, pref_n]; exact hcc'⟩
    exact (hg2 c).trans (this.trans (hg1 c'))
  have h1 : #(Ioo (a j) (b j)) ≤ #A :=
    mk_le_of_injective (f := fun c => (⟨g c, hgA c⟩ : A))
      (fun c c' h => hmono.injective (congrArg Subtype.val h))
  have hr : ((a j : I) : ℝ) < (b j : I) := hjl
  have h2 : 𝔠 ≤ #(Ioo (a j) (b j)) := by
    rw [← mk_Ioo_real hr]
    refine mk_le_of_injective (f := fun r : Ioo ((a j : I) : ℝ) (b j : I) =>
      (⟨⟨r.val, (a j).property.1.trans r.property.1.le, r.property.2.le.trans (b j).property.2⟩,
        show ((a j : I) : ℝ) < r.val from r.property.1,
        show r.val < ((b j : I) : ℝ) from r.property.2⟩ :
        Ioo (a j) (b j))) ?_
    intro r r' h
    exact Subtype.ext (congrArg (fun z : Ioo (a j) (b j) => ((z : I) : ℝ)) h)
  exact absurd (h2.trans h1) (not_le.2 hA)

/-! ### Cardinalities -/

theorem mk_I : #I = 𝔠 := mk_Icc_real zero_lt_one

theorem mk_T : #(Dsetᶜ : Set I) = 𝔠 := by
  have : Infinite I := infinite_iff.2 (mk_I ▸ aleph0_le_continuum)
  rw [mk_compl_of_infinite _ ?_, mk_I]
  rw [mk_I]
  exact (le_aleph0_iff_set_countable.2 Dset_countable).trans_lt aleph0_lt_continuum

theorem mk_arrow_nat {Y : Type} (h : #Y = 𝔠) : #(ℕ → Y) = 𝔠 := by
  rw [← power_def, h, mk_nat, continuum_power_aleph0]

theorem mk_X : #X = 𝔠 := mk_arrow_nat mk_I

theorem mk_V : #V = 𝔠 := mk_arrow_nat mk_T

/-! ### Many almost-everywhere-different functions -/

theorem exists_family (W : Type) [Infinite W] : ∃ F : Set (W → W), #W < #F ∧
    F.Pairwise (fun f g => #{w // f w = g w} < #W) := by
  classical
  obtain ⟨r, hr1, hr2⟩ := exists_rel_mk_fibers_lt W
  let S : Set (Set (W → W)) := {F | F.Pairwise (fun f g => #{w // f w = g w} < #W)}
  obtain ⟨M, hM⟩ := zorn_subset S (by
    intro c hcS hc
    refine ⟨⋃₀ c, ?_, fun s hs => subset_sUnion_of_mem hs⟩
    intro f hf g hg hfg
    obtain ⟨s, hs, hfs⟩ := hf
    obtain ⟨t, ht, hgt⟩ := hg
    rcases hc.total hs ht with h | h
    · exact hcS ht (h hfs) hgt hfg
    · exact hcS hs hfs (h hgt) hfg)
  refine ⟨M, ?_, hM.prop⟩
  by_contra hle
  push Not at hle
  obtain ⟨i⟩ : Nonempty (M ↪ W) := hle
  let h : W → (W → W) := fun w => if hw : ∃ m : M, i m = w then hw.choose.val else id
  have hrange : ∀ m ∈ M, ∃ w, h w = m := fun m hm => ⟨i ⟨m, hm⟩, by
    have hw : ∃ m' : M, i m' = i ⟨m, hm⟩ := ⟨_, rfl⟩
    simp only [h, dite_eq_left hw]
    exact congrArg Subtype.val (i.injective hw.choose_spec)⟩
  have hsmall : ∀ w : W, ((fun η => h η w) '' {η | r η w})ᶜ.Nonempty := by
    intro w
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hemp
    have : #W ≤ #{η // r η w} := by
      rw [← mk_univ, ← hemp]; exact mk_image_le
    exact (hr2 w).not_ge this
  choose f0 hf0 using hsmall
  have hagree : ∀ η, #{w // f0 w = h η w} < #W := by
    intro η
    refine lt_of_le_of_lt ?_ (hr1 η)
    refine mk_le_of_injective
      (f := fun w => (⟨w.val, fun hr => hf0 w.val ⟨η, hr, w.property.symm⟩⟩ :
      {y // ¬ r η y})) ?_
    intro a b hab
    exact Subtype.ext (Subtype.mk.inj hab)
  have hnotin : f0 ∉ M := by
    intro hf
    obtain ⟨w, hw⟩ := hrange f0 hf
    have := hagree w
    rw [hw] at this
    have e : #{x // f0 x = f0 x} = #W := mk_congr (Equiv.subtypeUnivEquiv (fun x => rfl))
    exact this.ne e
  have hS : insert f0 M ∈ S := by
    refine hM.prop.insert fun g hg _ => ?_
    obtain ⟨w, rfl⟩ := hrange g hg
    refine ⟨hagree w, ?_⟩
    rw [mk_congr (Equiv.subtypeEquivRight (fun x => eq_comm) :
      {x // h w x = f0 x} ≃ {x // f0 x = h w x})]
    exact hagree w
  have := hM.eq_of_subset hS (subset_insert _ _)
  exact hnotin (by rw [this]; exact mem_insert _ _)

/-! ### Extraresolvability -/

theorem extra : IsExtraresolvable X := by
  have : Infinite V := infinite_iff.2 (mk_V ▸ aleph0_le_continuum)
  obtain ⟨F, hF, hpw⟩ := exists_family V
  have hT : (Dsetᶜ : Set I).Nonempty := by
    rw [← Set.nonempty_coe_sort, ← mk_ne_zero_iff, mk_T]; exact continuum_ne_zero
  obtain ⟨t0, ht0⟩ := hT
  let v0 : V := fun _ => ⟨t0, ht0⟩
  have hK : #K ≤ #V := by
    rw [mk_V, ← mk_X]
    exact mk_le_of_injective (f := fun k : K => p k v0) (fun k k' h => (p_inj h).1)
  obtain ⟨d⟩ : Nonempty (K ↪ V) := hK
  refine ⟨F, fun f => range (fun k : K => p k (f.val (d k))), ?_, ?_, univ, isOpen_univ,
    univ_nonempty, ?_⟩
  · intro f
    rw [dense_iff_inter_open]
    intro U hU hne
    obtain ⟨k, hk⟩ := cell hU hne
    exact ⟨_, hk _, k, rfl⟩
  · intro f g hfg
    apply nowhereDense_of_lt
    have hsub : range (fun k : K => p k (f.val (d k))) ∩ range (fun k : K => p k (g.val (d k))) ⊆
        (fun k : K => p k (f.val (d k))) '' {k | f.val (d k) = g.val (d k)} := by
      rintro x ⟨⟨k, rfl⟩, ⟨k', hk'⟩⟩
      obtain ⟨hkk, hv⟩ := p_inj hk'
      subst hkk
      exact ⟨k', hv.symm, rfl⟩
    refine (mk_le_mk_of_subset hsub).trans_lt (mk_image_le.trans_lt ?_)
    rw [← mk_V]
    refine lt_of_le_of_lt ?_ (hpw f.property g.property (fun h => hfg (Subtype.ext h)))
    exact mk_le_of_injective (f := fun k : {k | f.val (d k) = g.val (d k)} =>
      (⟨d k.val, k.property⟩ : {w // f.val w = g.val w})) (fun a b h => Subtype.ext (d.injective
        (congrArg Subtype.val h)))
  · rw [mk_univ, mk_X, ← mk_V]; exact hF

/-- Verified resolution of TBE-OP-1815. -/
public theorem proved : AlasCompactFirstCountableExtraresolvableZfc :=
  ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, crowded, extra⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1815
