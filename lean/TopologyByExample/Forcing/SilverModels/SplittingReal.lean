/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.Principles.Miller
public import TopologyByExample.Forcing.ProperModels.Reals
public import TopologyByExample.Forcing.SilverModels.Poset

/-!
# Silver forcing splits the infinite sets of the ground model

Let `x` be the generic partial function, and let `c` be a set of natural numbers such that exactly
one of `k` and `k + 1` belongs to `c` if and only if `x(k) = 1`. A condition with a free place `k`
between two elements of an infinite set `A` can be extended, by either value at `k`, so that it
decides whether the two elements lie on the same side of `c`, and the two values give different
answers. So `c` splits all infinite sets of the ground model.

If this happens at arbitrarily late stages of an iteration of length `ω₂` then no family of `ℵ₁`
infinite sets is unsplit in the last model.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Silver

open TransitiveModel ProperIteration PartitionForcing PPointLimit

/-- The poset adds a set of natural numbers which splits all infinite sets of the model: it meets
each of them and contains none of them. -/
@[expose] def AddsSplitting (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∃ c ∈ (N.extend Q hH).carrier, c ⊆ ZFSet.omega ∧
    ∀ A ∈ N.carrier, IsInfiniteSubOmega A → (∃ n ∈ A, n ∈ c) ∧ ∃ n ∈ A, n ∉ c

/-- The set `c` changes sides exactly after the places where `x` has the value `1`. -/
private def Track (x c : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega.{u}, insert k k ∈ c ↔ (k ∈ c ↔ ZFSet.pair k (zfNat 1) ∉ x)

private theorem exists_track {V : Set ZFSet.{u}} [TransitiveModel V] {x : ZFSet.{u}}
    (hx : x ∈ V) : ∃ c ∈ V, c ⊆ ZFSet.omega ∧ Track x c := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 : zfNat.{u} 1 ∈ V := trans hω (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ V := trans hω (zfNat_mem_omega 2)
  have h10 : zfNat.{u} 1 ≠ ∅ := fun h ↦ by
    have := zfNat_injective.{u} (show zfNat.{u} 1 = zfNat 0 from h)
    omega
  obtain ⟨f, hf, hff, -, hs⟩ := exists_sequence_of_definable h2
    (mem_zfNat_two.mpr (.inl rfl) : (∅ : ZFSet.{u}) ∈ zfNat 2)
    (R := fun k y z ↦ z = ∅ ↔ (y = ∅ ↔ ZFSet.pair k (zfNat 1) ∉ x)) (by zfdef) fun k _ y _ ↦ by
      by_cases h : y = ∅ ↔ ZFSet.pair k (zfNat 1) ∉ x
      · exact ⟨∅, mem_zfNat_two.mpr (.inl rfl), iff_of_true rfl h⟩
      · exact ⟨zfNat 1, mem_zfNat_two.mpr (.inr rfl), iff_of_false h10 h⟩
  have hfn := isFunction_of_isFunc hff
  have hi {k} (hk : k ∈ ZFSet.omega) : ZFSet.pair k ∅ ∈ f ↔ apply f k = ∅ :=
    ⟨apply_eq_of_mem hfn, fun h ↦ h ▸ pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ hk)⟩
  refine ⟨ZFSet.sep (fun k ↦ ZFSet.pair k ∅ ∈ f) ZFSet.omega, sep_mem_of_definable (by zfdef) hω,
    ZFSet.sep_subset, fun k hk ↦ ?_⟩
  rw [ZFSet.mem_sep, ZFSet.mem_sep, and_iff_right hk, and_iff_right (ZFSet.omega_succ hk), hi hk,
    hi (ZFSet.omega_succ hk)]
  exact hs k hk

private theorem same_of_iff {a b x y : Prop} (h : x ↔ y) :
    (a ↔ b) ↔ ((a ↔ ¬x) ↔ (b ↔ ¬y)) := by tauto

private theorem change_of_not_iff {a b x y : Prop} (h : ¬(x ↔ y)) :
    (a ↔ b) ↔ ¬((a ↔ ¬x) ↔ (b ↔ ¬y)) := by tauto

/-- Two sets which follow partial functions with the same values `1` on an interval are related in
the same way at its ends. -/
private theorem Track.agree {x y c d : ZFSet.{u}} (h : Track x c) (h' : Track y d) {m n : ℕ}
    (hmn : m ≤ n) (hxy : ∀ k, m ≤ k → k < n →
      (ZFSet.pair (zfNat k) (zfNat 1) ∈ x ↔ ZFSet.pair (zfNat k) (zfNat 1) ∈ y)) :
    (zfNat m ∈ c ↔ zfNat m ∈ d) ↔ (zfNat n ∈ c ↔ zfNat n ∈ d) := by
  induction hmn with
  | refl => rfl
  | @step n hmn ih =>
    have h₁ : zfNat (n + 1) ∈ c ↔ _ := h _ (zfNat_mem_omega n)
    have h₂ : zfNat (n + 1) ∈ d ↔ _ := h' _ (zfNat_mem_omega n)
    have h₃ := hxy n hmn (Nat.lt_succ_self n)
    have ih := ih fun k hk hkn ↦ hxy k hk (Nat.lt_succ_of_lt hkn)
    exact ih.trans ((same_of_iff h₃).trans (iff_congr h₁ h₂).symm)

/-- If the values `1` differ at exactly one place of an interval, then the relation changes. -/
private theorem Track.differ {x y c d : ZFSet.{u}} (h : Track x c) (h' : Track y d) {m n k : ℕ}
    (hmk : m ≤ k) (hkn : k < n) (hk : ¬(ZFSet.pair (zfNat k) (zfNat 1) ∈ x ↔
      ZFSet.pair (zfNat k) (zfNat 1) ∈ y)) (hxy : ∀ i, m ≤ i → i < n → i ≠ k →
      (ZFSet.pair (zfNat i) (zfNat 1) ∈ x ↔ ZFSet.pair (zfNat i) (zfNat 1) ∈ y)) :
    (zfNat m ∈ c ↔ zfNat m ∈ d) ↔ ¬(zfNat n ∈ c ↔ zfNat n ∈ d) := by
  have ha := h.agree h' hmk fun i hi hik ↦ hxy i hi (by omega) (by omega)
  have hb := h.agree h' (Nat.succ_le_of_lt hkn) fun i hi hin ↦ hxy i (by omega) hin (by omega)
  have h₁ : zfNat (k + 1) ∈ c ↔ _ := h _ (zfNat_mem_omega k)
  have h₂ : zfNat (k + 1) ∈ d ↔ _ := h' _ (zfNat_mem_omega k)
  exact ha.trans ((change_of_not_iff hk).trans (not_congr ((iff_congr h₁ h₂).symm.trans hb)))

/-- The condition `g` decides that two elements of `A` are on different sides. -/
private def Decides (V : Set ZFSet.{u}) [TransitiveModel V] (A g : ZFSet.{u}) : Prop :=
  ∃ c ∈ powersetIn V ZFSet.omega.{u}, Track g c ∧ ∃ m ∈ A, ∃ n ∈ A, ¬(m ∈ c ↔ n ∈ c) ∧ m ∈ n ∧
    ∀ k ∈ n, m ⊆ k → ∃ b ∈ zfNat.{u} 2, ZFSet.pair k b ∈ g

private theorem definable_decides {V : Set ZFSet.{u}} [TransitiveModel V] {A : ZFSet.{u}}
    (hA : A ∈ V) : Definable1 V (Decides V A) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 : zfNat.{u} 1 ∈ V := trans hω (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ V := trans hω (zfNat_mem_omega 2)
  have h3 : powersetIn V ZFSet.omega.{u} ∈ V := powersetIn_mem hω
  unfold Decides Track
  zfdef

/-- The function on `F` which has the value `1` exactly at `j`. -/
private noncomputable def bump (F j : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun i b ↦ b = ∅ ↔ i ≠ j) F (zfNat 2)

private theorem pair_mem_bump {F j i b : ZFSet.{u}} :
    ZFSet.pair i b ∈ bump F j ↔ i ∈ F ∧ b ∈ zfNat.{u} 2 ∧ (b = ∅ ↔ i ≠ j) := by
  constructor
  · intro h
    obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h₁, h₂, h⟩
  · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩

private theorem isFunc_bump (F j : ZFSet.{u}) : ZFSet.IsFunc F (zfNat.{u} 2) (bump F j) := by
  refine ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨i, hi, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hb⟩
  · by_cases h : i = j
    · refine ⟨zfNat 1, pair_mem_bump.mpr ⟨hi, mem_zfNat_two.mpr (.inr rfl),
        iff_of_false zfNat_one_ne_empty (not_not_intro h)⟩, fun b hb ↦ ?_⟩
      obtain ⟨-, hb, h'⟩ := pair_mem_bump.mp hb
      exact (mem_zfNat_two.mp hb).resolve_left fun h0 ↦ h'.mp h0 h
    · refine ⟨∅, pair_mem_bump.mpr ⟨hi, mem_zfNat_two.mpr (.inl rfl), iff_of_true rfl h⟩,
        fun b hb ↦ (pair_mem_bump.mp hb).2.2.mpr h⟩

/-- Each condition has an extension which decides that two elements of `A` are on different
sides. -/
private theorem exists_decides {V : Set ZFSet.{u}} [TransitiveModel V] {A f : ZFSet.{u}}
    (hA : IsInfiniteSubOmega A) (hf : f ∈ V) (hfs : IsSilver f) :
    ∃ g ∈ V, IsSilver g ∧ f ⊆ g ∧ Decides V A g := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h2 : zfNat.{u} 2 ∈ V := trans hω (zfNat_mem_omega 2)
  have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := mem_zfNat_two.mpr (.inr rfl)
  obtain ⟨m, hm, -⟩ := hA.2 _ ZFSet.omega_zero
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hA.1 hm)
  obtain ⟨k, hk, hmk, hfk⟩ := hfs.2.2 _ (zfNat_mem_omega m)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨n, hn, hkn⟩ := hA.2 _ hk
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hA.1 hn)
  have hmk := zfNat_subset_iff.mp hmk
  have hkn := zfNat_mem_iff.mp hkn
  have hnV : zfNat.{u} n ∈ V := trans hω (zfNat_mem_omega n)
  let F := ZFSet.sep (fun i ↦ ∀ b ∈ zfNat.{u} 2, ZFSet.pair i b ∉ f) (zfNat n)
  have hFV : F ∈ V := sep_mem_of_definable (by zfdef) hnV
  have hF : F ∈ finSubsetsIn V ZFSet.omega := (mem_finSubsetsIn hω).mpr ⟨hFV,
    fun i hi ↦ isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) (ZFSet.mem_sep.mp hi).1,
    isFiniteIn_of_subset hFV hnV ZFSet.sep_subset (isFiniteIn_zfNat n)⟩
  let g (j : ZFSet.{u}) := f ∪ bump F j
  have hg {j} (hj : j ∈ V) : g j ∈ V ∧ IsSilver (g j) :=
    ⟨union_mem hf (pairSep_mem (by zfdef) hFV h2), hfs.union hF (isFunc_bump F j)
      fun i b c hb hc ↦ ((ZFSet.mem_sep.mp (pair_mem_bump.mp hc).1).2 b
        (ZFSet.pair_mem_prod.mp (hfs.1 hb)).2 hb).elim⟩
  have hkF : zfNat k ∈ F := ZFSet.mem_sep.mpr ⟨zfNat_mem_iff.mpr hkn, hfk⟩
  have hdom {j} (i) (hi : i ∈ zfNat.{u} n) : ∃ b ∈ zfNat.{u} 2, ZFSet.pair i b ∈ g j := by
    by_cases h : ∃ b ∈ zfNat.{u} 2, ZFSet.pair i b ∈ f
    · obtain ⟨b, hb, h⟩ := h
      exact ⟨b, hb, ZFSet.mem_union.mpr (.inl h)⟩
    · push Not at h
      obtain ⟨b, hb, -⟩ := (isFunc_bump F j).2 i (ZFSet.mem_sep.mpr ⟨hi, h⟩)
      exact ⟨b, (pair_mem_bump.mp hb).2.1, ZFSet.mem_union.mpr (.inr hb)⟩
  have hone {j i} : ZFSet.pair i (zfNat 1) ∈ g j ↔ ZFSet.pair i (zfNat 1) ∈ f ∨ i ∈ F ∧ i = j := by
    refine ZFSet.mem_union.trans (or_congr_right (pair_mem_bump.trans (and_congr_right fun _ ↦ ?_)))
    rw [and_iff_right h12, iff_false_left zfNat_one_ne_empty, not_not]
  have hkV : zfNat.{u} k ∈ V := trans hω hk
  obtain ⟨c, hc, hcω, htc⟩ := exists_track (hg hω).1
  obtain ⟨d, hd, hdω, htd⟩ := exists_track (hg hkV).1
  have hkf : ZFSet.pair (zfNat k) (zfNat 1) ∉ f := hfk _ h12
  have key := htc.differ htd hmk hkn (by
      rw [hone, hone]
      exact fun h ↦ (h.mpr (.inr ⟨hkF, rfl⟩)).elim hkf
        fun h ↦ ZFSet.mem_irrefl _ (h.2 ▸ hk)) fun i _ _ hik ↦ by
      rw [hone, hone]
      refine or_congr_right (and_congr_right fun _ ↦ iff_of_false (fun h ↦ ?_)
        fun h ↦ hik (zfNat_injective h))
      exact ZFSet.mem_irrefl _ (h ▸ zfNat_mem_omega i)
  have hmn : zfNat.{u} m ∈ zfNat.{u} n := zfNat_mem_iff.mpr (by omega)
  by_cases h : zfNat m ∈ c ↔ zfNat n ∈ c
  · refine ⟨g (zfNat k), (hg hkV).1, (hg hkV).2, fun _ h ↦ ZFSet.mem_union.mpr (.inl h), d,
      (mem_powersetIn hω).mpr ⟨hd, hdω⟩, htd, _, hm, _, hn, ?_, hmn, fun i hi _ ↦ hdom i hi⟩
    tauto
  · exact ⟨g ZFSet.omega, (hg hω).1, (hg hω).2, fun _ h ↦ ZFSet.mem_union.mpr (.inl h), c,
      (mem_powersetIn hω).mpr ⟨hc, hcω⟩, htc, _, hm, _, hn, h, hmn, fun i hi _ ↦ hdom i hi⟩

/-- **Silver forcing splits the infinite sets of the ground model.** -/
theorem addsSplitting_silver {M N : CTM.{u}} (hN : M.carrier ⊆ N.carrier) :
    AddsSplitting N (silver hN) := by
  intro H hH
  let Q := silver hN
  let x := ZFSet.sUnion (genericSet Q H)
  have hx : x ∈ (N.extend Q hH).carrier :=
    sUnion_mem (genericSet_mem_genericExtension Q hH.toIsFilter)
  have hxi {z} : z ∈ x ↔ ∃ f ∈ H, z ∈ f := ZFSet.mem_sUnion.trans
    ⟨fun ⟨f, hf, h⟩ ↦ ⟨f, (mem_genericSet hH.subset).mp hf, h⟩,
      fun ⟨f, hf, h⟩ ↦ ⟨f, (mem_genericSet hH.subset).mpr hf, h⟩⟩
  obtain ⟨c, hc, hcω, htc⟩ := exists_track hx
  refine ⟨c, hc, hcω, fun A hA hAi ↦ ?_⟩
  obtain ⟨g, hg, ⟨d, -, htd, m, hm, n, hn, hne, hmn, hdom⟩, -⟩ :=
    hH.meets_definable_denseBelow hH.one_mem (definable_decides hA) fun f hf _ ↦ by
      obtain ⟨hf, hfs⟩ := (mem_silver hN).mp hf
      obtain ⟨g, hg, hgs, hfg, h⟩ := exists_decides hAi hf hfs
      exact ⟨g, (mem_silver hN).mpr ⟨hg, hgs⟩, (silver_le hN).mpr ⟨⟨hg, hgs⟩, ⟨hf, hfs⟩, hfg⟩, h⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hAi.1 hm)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hAi.1 hn)
  have hmn := zfNat_mem_iff.mp hmn
  have h := htc.agree htd hmn.le fun k hmk hkn ↦ by
    refine ⟨fun h ↦ ?_, fun h ↦ hxi.mpr ⟨g, hg, h⟩⟩
    obtain ⟨f, hf, hkf⟩ := hxi.mp h
    obtain ⟨b, hb, hbg⟩ := hdom _ (zfNat_mem_iff.mpr hkn) (zfNat_subset_iff.mpr hmk)
    obtain ⟨r, hr, hrf, hrg⟩ := hH.directed hf hg
    obtain ⟨⟨-, hrs⟩, -, hfr⟩ := (silver_le hN).mp hrf
    exact hrs.2.1 _ (zfNat_mem_omega k) _ hb _ (mem_zfNat_two.mpr (.inr rfl))
      (((silver_le hN).mp hrg).2.2 hbg) (hfr hkf) ▸ hbg
  have hdiff : ¬(zfNat m ∈ c ↔ zfNat n ∈ c) := by tauto
  by_cases h' : zfNat m ∈ c
  · exact ⟨⟨_, hm, h'⟩, _, hn, fun h'' ↦ hdiff (iff_of_true h' h'')⟩
  · exact ⟨⟨_, hn, by tauto⟩, _, hm, h'⟩

/-- **Cofinally many splitting reals** refute the reaping principle, that is, `𝔯 > ℵ₁`. -/
theorem _root_.TopologyByExample.Forcing.ProperIteration.CHStages.not_millerReaping {M : CTM.{u}}
    {spec : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
    (hAll : CHStages spec) (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)
    (h : Cofinally spec AddsSplitting) : ¬ MillerReapingIn (M.extend _ hG).carrier := by
  rintro ⟨B, hB, hi, hinf, hr⟩
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨N, Q, hΦ, hN, H, hH, hsub⟩ := hAll.exists_catch hG h hω
    (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1)) hB (fun S hS ↦ (hinf S hS).1) hi
  obtain ⟨c, hc, hcω, hs⟩ := hΦ H hH
  obtain ⟨b, hb, h⟩ := hr c ((mem_powersetIn omega_mem).mpr ⟨hsub hc, hcω⟩)
  obtain ⟨⟨m, hm, hmc⟩, n, hn, hnc⟩ := hs b (hN b hb) (hinf b hb)
  rcases h with h | h
  · exact hnc (h hn)
  · exact ZFSet.notMem_empty m (h ▸ ZFSet.mem_inter.mpr ⟨hm, hmc⟩)

@[inherit_doc CHStages.not_millerReaping]
theorem _root_.TopologyByExample.Forcing.ProperIteration.AllPic.not_millerReaping {M : CTM.{u}}
    {spec : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}} (hCH : CHIn M.carrier)
    (hAll : AllPic spec) (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)
    (h : Cofinally spec AddsSplitting) : ¬ MillerReapingIn (M.extend _ hG).carrier :=
  (hAll.chStages hCH).not_millerReaping hG h

end TopologyByExample.Forcing.Silver
