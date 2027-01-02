/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductFinal
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SplitRead

/-!
# Reading the model in the full universe

If the full universe has the properties of the final model, then the open splitting number is
smaller than the least weight of an infinite compact Hausdorff space without nontrivial convergent
sequences.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel OpenSplit Filter Set Cardinal UniverseCode
open OpenProblems.CondensedTopology.OpenSplit Sapirovskii MillerBridge

variable {X : ZFSet.{0}}

/-- The well-ordered type of the members of an ordinal. -/
abbrev Below (X : ZFSet.{0}) : Type := X.rank.ToType

/-- The coding of the members of an ordinal. -/
def below (h : ZFSet.IsOrdinal X) : UniverseCode (Below X) X :=
  UniverseCode.ord h.toZFSet_rank_eq.symm

theorem below_mem {h : ZFSet.IsOrdinal X} {a b : Below X} :
    (below h).enc a ∈ (below h).enc b ↔ a < b := UniverseCode.ord_mem_ord

theorem mem_below {h : ZFSet.IsOrdinal X} {x : ZFSet.{0}} {a : Below X} :
    x ∈ (below h).enc a ↔ ∃ b < a, (below h).enc b = x := UniverseCode.mem_ord

/-- Regular uncountable cardinals of the universe are regular indices. -/
theorem isRegularIndex_below (h : IsRegularUncountableIn univ X) :
    IsRegularIndex (Below X) := by
  obtain ⟨⟨⟨ho, hc⟩, -, hr⟩, hw⟩ := h
  let c := below ho
  have hlt {a : ZFSet.{0}} (ha : a ∈ X) : ZFSet.card a < #(Below X) := by
    rw [← c.card_eq, ← not_le, ← hasInjectionIn_univ_iff]
    exact hc a ha
  refine ⟨?_, fun a ↦ ?_, fun s hs ↦ ?_⟩
  · have h := hlt hw
    rwa [nat.card_eq, mk_nat] at h
  · have h := hlt (c.mem a)
    have he : c.enc a = c.subsetCode (Iio a) := by
      ext x
      rw [mem_below, c.mem_subsetCode]
      rfl
    rwa [he, card_subsetCode] at h
  · have hs' : (#s).ord < X.rank := by
      by_contra! h
      have h' := Ordinal.card_le_card h
      rw [card_ord, ← mk_toType] at h'
      exact h'.not_gt hs
    let d : UniverseCode (#s).ord.ToType (#s).ord.toZFSet := UniverseCode.ord rfl
    have hα : (#s).ord.toZFSet ∈ X := by
      have h := Ordinal.toZFSet_mem_toZFSet_iff.2 hs'
      exact (congrArg ((#s).ord.toZFSet ∈ ·) ho.toZFSet_rank_eq).mp h
    obtain ⟨e⟩ : Nonempty ((#s).ord.ToType ≃ s) := by
      rw [← Cardinal.eq, mk_ord_toType]
    obtain ⟨β, hβ, hb⟩ := hr _ hα (d.graph c fun x ↦ (e x).val) (mem_univ _) (d.isFunc_graph c _)
    obtain ⟨b, rfl⟩ := (c.mem_iff β).mp hβ
    refine ⟨b, fun a ha ↦ below_mem.mp (?_ : c.enc a ∈ c.enc b)⟩
    have h := hb _ (d.mem (e.symm ⟨a, ha⟩))
    rwa [d.apply_graph, e.apply_symm_apply] at h

/-- The product bound in the universe. -/
theorem productBound {ν L s l U : ZFSet.{0}} (h : Final univ ν L s l U) :
    ProductBound #(Below ν) fun n ↦ Below (apply L (zfNat n)) := by
  have ho := h.regular.1.1.1
  have hL (n : ℕ) : apply L (zfNat n) ∈ ν := apply_mem_codomain h.func (zfNat_mem_omega n)
  let c := below ho
  let d (n : ℕ) := below (ho.mem (hL n))
  have hd (n : ℕ) (x : Below (apply L (zfNat n))) : ∃ b, c.enc b = (d n).enc x :=
    (c.mem_iff _).mp (ho.isTransitive _ (hL n) ((d n).mem x))
  choose b hb using hd
  have small {Y Z : ZFSet.{0}} (hZ : IsRegularUncountableIn univ Z) (hY : Y ∈ Z) :
      #(Below Y) < #(Below Z) := by
    rw [← (below hZ.1.1.1).card_eq, ← (below (hZ.1.1.1.mem hY)).card_eq, ← not_le,
      ← hasInjectionIn_univ_iff]
    exact hZ.1.1.2 _ hY
  have hν := isRegularIndex_below h.regular
  refine ⟨fun n ↦ isRegularIndex_below (h.factor _ (zfNat_mem_omega n)), fun n ↦
    small (h.factor _ (zfNat_mem_omega _)) (h.increasing _ (zfNat_mem_omega _) _
      (zfNat_mem_iff.mpr n.lt_succ_self)), fun n ↦ small h.regular (hL n), fun {J} hJ g ↦ ?_⟩
  have ne (n : ℕ) : Nonempty (Below (apply L (zfNat n))) :=
    have := (isRegularIndex_below (h.factor _ (zfNat_mem_omega n))).infinite
    inferInstance
  rcases isEmpty_or_nonempty J with hJe | hJe
  · exact ⟨fun n ↦ (ne n).some, fun i ↦ hJe.elim i⟩
  obtain ⟨i₀⟩ := hJe
  obtain ⟨e⟩ : Nonempty (J ↪ Below ν) := hJ
  let r : Below ν → J := Function.extend e id fun _ ↦ i₀
  have hr (i : J) : r (e i) = i := e.injective.extend_apply _ _ i
  let F := (c.pairs nat).graph c fun p ↦ b p.2 (g (r p.1) p.2)
  have hF (x : Below ν) (n : ℕ) : apply F (ZFSet.pair (c.enc x) (zfNat n)) =
      (d n).enc (g (r x) n) :=
    ((c.pairs nat).apply_graph c _ (x, n)).trans (hb _ _)
  obtain ⟨G, -, hG, hGL, hGb⟩ := h.bound F (mem_univ _) ((c.pairs nat).isFunc_graph c _)
    (by
      intro i hi n hn
      obtain ⟨x, rfl⟩ := (c.mem_iff i).mp hi
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      rw [hF]
      exact (d m).mem _)
  have hval (n : ℕ) : ∃ y, (d n).enc y = apply G (zfNat n) :=
    ((d n).mem_iff _).mp (hGL _ (zfNat_mem_omega n))
  choose f hf using hval
  refine ⟨f, fun i ↦ ?_⟩
  obtain ⟨m, hm, hb'⟩ := hGb _ (c.mem (e i))
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  filter_upwards [eventually_gt_atTop k] with n hn
  have h' := hb' _ (zfNat_mem_omega n) (zfNat_mem_iff.mpr hn)
  rw [hF, hr, ← hf] at h'
  exact below_mem.mp h'

private theorem compl_code (E : Set ℕ) :
    ZFSet.omega \ (R.enc E) = R.enc Eᶜ := by
  ext x
  rw [ZFSet.mem_sdiff]
  constructor
  · rintro ⟨hx, hE⟩
    obtain ⟨n, rfl⟩ := (nat.mem_iff x).mp hx
    exact nat.enc_mem.mpr fun h ↦ hE (nat.enc_mem.mpr h)
  · intro hx
    obtain ⟨n, hn, rfl⟩ := nat.mem_subsetCode.mp hx
    exact ⟨nat.mem n, fun h ↦ hn (nat.enc_mem.mp h)⟩

private theorem mem_tailFilter {A E : Set ℕ} (h : AlmostSubset (R.enc A) (R.enc E)) :
    E ∈ tailFilter A := by
  obtain ⟨k, hk⟩ := almost_iff.mp h
  exact mem_inf_principal.mpr ((eventually_ge_atTop k).mono fun n hn hA ↦ hk n hA hn)

/-- The tower in the universe. -/
def ambientTower {ν L s l U : ZFSet.{0}} (h : Final univ ν L s l U) : Tower (Below ν) :=
  let c := below h.regular.1.1.1
  have hs (i : Below ν) : R.enc (nat.preim (apply s (c.enc i))) = apply s (c.enc i) :=
    nat.subsetCode_preim (h.infinite _ (c.mem i)).1
  { S := fun i ↦ nat.preim (apply s (c.enc i))
    old := fun i ↦ {A | R.enc A ∈ apply l (c.enc i)}
    infinite := fun i ↦ infinite_iff.mp ((hs i).symm ▸ h.infinite _ (c.mem i))
    decides := fun E ↦ by
      obtain ⟨b, hb, hd⟩ := h.decides _ (R.mem E)
      obtain ⟨x, rfl⟩ := (c.mem_iff b).mp hb
      obtain ⟨y, hy⟩ := (isRegularIndex_below h.regular).exists_gt {x}
        ((mk_singleton x).trans_lt (one_lt_aleph0.trans (isRegularIndex_below h.regular).aleph0_lt))
      have hy' (j) (hj : j ≥ y) : c.enc x ∈ c.enc j :=
        below_mem.mpr ((hy x rfl).trans_le hj)
      refine ⟨y, hd.imp (fun hd j hj ↦ mem_tailFilter ?_) fun hd j hj ↦ mem_tailFilter ?_⟩
      · exact (hs j).symm ▸ hd _ (c.mem j) (hy' j hj)
      · rw [hs j, ← compl_code]
        exact hd _ (c.mem j) (hy' j hj)
    mono := fun i j hij A hA ↦ by
      rcases hij.eq_or_lt with rfl | hij
      · exact hA
      · exact h.mono _ (c.mem j) _ (below_mem.mpr hij) (show R.enc A ∈ apply l (c.enc i) from hA)
    capture := fun E ↦ by
      obtain ⟨i, hi, hE⟩ := h.capture _ (R.mem E)
      obtain ⟨x, rfl⟩ := (c.mem_iff i).mp hi
      exact ⟨x, hE⟩
    separation := by
      intro I _ _ hI hc a ha E h₁ h₂
      have hne : Nonempty I := have := hI.infinite; inferInstance
      obtain ⟨b, hb⟩ := (isRegularIndex_below h.regular).exists_gt_range hc a
      obtain ⟨t, ht, hmin⟩ := wellFounded_lt.has_min {b | ∀ i, a i < b} ⟨b, hb⟩
      have hlt {x : Below ν} (hx : x < t) : ∃ i, x < a i := by
        have hn : ¬ ∀ i, a i < x := fun hh ↦ hmin x hh hx
        push Not at hn
        obtain ⟨i, hi⟩ := hn
        obtain ⟨j, hj⟩ := hI.exists_gt {i}
          ((mk_singleton i).trans_lt (one_lt_aleph0.trans hI.aleph0_lt))
        exact ⟨j, hi.trans_lt (ha (hj i rfl))⟩
      have hcut : LongCut univ (c.enc t) := by
        refine ⟨h.regular.1.1.1.mem (c.mem t), ?_, ?_, ?_⟩
        · exact ⟨_, below_mem.mpr (ht hne.some)⟩
        · intro x hx
          obtain ⟨y, hy, rfl⟩ := mem_below.mp hx
          obtain ⟨i, hi⟩ := hlt hy
          exact ⟨_, below_mem.mpr (ht i), below_mem.mpr hi⟩
        · intro f _ hf
          have hv (n : ℕ) : ∃ i, apply f (zfNat n) ∈ c.enc (a i) := by
            obtain ⟨y, hy, he⟩ := mem_below.mp (apply_mem_codomain hf (zfNat_mem_omega n))
            obtain ⟨i, hi⟩ := hlt hy
            exact ⟨i, he ▸ below_mem.mpr hi⟩
          choose i hi using hv
          obtain ⟨j, hj⟩ := hI.exists_gt_range (mk_nat.trans_lt hI.aleph0_lt) i
          refine ⟨_, below_mem.mpr (ht j), fun n hn ↦ ?_⟩
          obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
          have ho := h.regular.1.1.1.mem (c.mem (a j))
          exact ho.isTransitive _ (below_mem.mpr (ha (hj m))) (hi m)
      have hoft {E : Set ℕ} (hE : ∃ᶠ i in atTop, OldWitness
          (fun i ↦ nat.preim (apply s (c.enc i))) (fun i ↦ {A | R.enc A ∈ apply l (c.enc i)})
          a E i) : Often (c.enc t) s l (R.enc E) := by
        intro x hx
        obtain ⟨y, hy, rfl⟩ := mem_below.mp hx
        obtain ⟨i, hi⟩ := hlt hy
        obtain ⟨j, hij, A, ⟨k, hk⟩, hA, hAs, hAE⟩ := frequently_atTop.mp hE i
        exact ⟨_, below_mem.mpr (ht j), below_mem.mpr (hi.trans_le (ha.monotone hij)),
          _, below_mem.mpr (ht k), _, hk, infinite_iff.mpr hA,
          (hs (a j)) ▸ subset_iff.mpr hAs, subset_iff.mpr hAE⟩
      refine h.separation _ (c.mem t) hcut _ (R.mem E) (hoft h₁) ?_
      rw [compl_code]
      exact hoft h₂ }

/-- **The comparison of the two cardinals in a universe with the properties of the final
model.** -/
theorem Final.openSplitting_lt {ν L s l U : ZFSet.{0}} (h : Final univ ν L s l U) :
    OpenProblems.CondensedTopology.OpenSplittingLtMinNoConvSeqWeight :=
  of_codes (ambientTower h) (isRegularIndex_below h.regular) (productBound h)
    (below h.regular.1.1.1) h.split

end TopologyByExample.Forcing.ProductModel
