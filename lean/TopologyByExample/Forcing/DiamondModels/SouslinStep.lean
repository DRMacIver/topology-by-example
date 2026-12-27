/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
public import TopologyByExample.Forcing.DiamondModels.SouslinColumns
public import TopologyByExample.Forcing.JointProfiles.Profiles
import TopologyByExample.Forcing.Combinatorics.PressingDown
import TopologyByExample.Forcing.ConvergenceModels.LastStep
import TopologyByExample.Forcing.NSVTower.Amalgamation
import TopologyByExample.Forcing.NSVTower.ChainCondition
import TopologyByExample.Forcing.NSVTower.CohenTower
import TopologyByExample.Forcing.NSVTower.Conditions
import TopologyByExample.Forcing.NSVTower.Model
import TopologyByExample.Forcing.NSVTower.Product
import TopologyByExample.Forcing.NSVTower.Stabilise
import TopologyByExample.Forcing.Preservation.CCCClubs
import TopologyByExample.Forcing.Souslin.TreeSize

/-!
# The splitting diamond after forcing with a Souslin tree

Let `b` be a generic branch of a Souslin tree `S`, and let `C` be a sequence of partial colourings
in the extension. The nodes of some level `Γ(δ)` decide what `C` does at `δ` with subsets of `δ`.
In the ground model we put all these possibilities into one sequence: the column of a node `s` of
the level `Γ(δ)` is an infinite set of numbers, and at the column of `s` we use the possibility for
`s`. We replace a finite set `F` by finite sets of codes of pairs `(u, β)`, for `β` in `F`, where
`u` is a node below `s`. We also add a marker for a node `p` whose chosen extension in the level
`Γ(δ)` is `s`. The splitting diamond of the ground model gives a sequence of functions, and in the
extension we read at `δ` the column of the node of `b` in the level `Γ(δ)`.

If this sequence fails for a set `A`, take a node `p` and consider the set of the codes of the pairs
`(u, β)` such that `u` forces that `β` belongs to `A`, and the marker for `p`. The marker makes sure
that only one column is chosen, so the ground model gives a `δ` at which this column is split. If
the extension of `p` which belongs to the column is in `b`, this is a contradiction. The set of
these extensions is dense.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiamondModels

open TransitiveModel Runs

variable {S Φ o k σ c D DA A A' C C' H H' δ p s : ZFSet.{u}}

/-- The finite set `F'` of codes belongs to the sequence at `δ` and at a number of the column
of a node. -/
@[expose] def Column (S Φ o k σ c D δ m F' : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, ∃ s ∈ S, ∃ p ∈ S, ZFSet.pair (ZFSet.pair s n) m ∈ k ∧
    ZFSet.pair (ZFSet.pair δ p) s ∈ σ ∧ (∃ x ∈ F', ZFSet.pair (ZFSet.pair p o) x ∈ c) ∧
    ∃ F ∈ Φ, F ⊆ δ ∧ ZFSet.pair s (ZFSet.pair δ (ZFSet.pair n F)) ∈ D ∧
      ∀ β ∈ F, ∃ u ∈ S, u ⊆ s ∧ ∃ x ∈ F', ZFSet.pair (ZFSet.pair u β) x ∈ c

/-- The set `A'` consists of the marker of `p` and the codes of the pairs in `DA`. -/
@[expose] def IsCoded (S o c DA p A' : ZFSet.{u}) : Prop :=
  ∀ x ∈ o, x ∈ A' ↔ ZFSet.pair (ZFSet.pair p o) x ∈ c ∨
    ∃ u ∈ S, ∃ β ∈ o, ZFSet.pair (ZFSet.pair u β) x ∈ c ∧ ZFSet.pair u β ∈ DA

/-- The numbers chosen by the codes are the numbers of one column which belong to numbers chosen by
the set in the extension. -/
theorem chosenAt_column {f : ℕ → ℕ} (ho : o.IsOrdinal) (hδo : δ ∈ o) (hΦ : IsFins o Φ)
    (hc : IsInjection (ZFSet.prod S (insert o o)) o c) (hp : p ∈ S) (hs : s ∈ S)
    (hC' : ∀ m ∈ ZFSet.omega, ∀ F ∈ Φ, Tr C' δ m F ↔ Column S Φ o k σ c D δ m F)
    (hf : ∀ i j, ZFSet.pair (ZFSet.pair s (zfNat i)) (zfNat j) ∈ k ↔ j = f i)
    (hσ : ∀ t, ZFSet.pair (ZFSet.pair δ p) t ∈ σ ↔ t = s) (hA' : IsCoded S o c DA p A')
    (hCD : ∀ n ∈ ZFSet.omega, ∀ F ∈ Φ, F ⊆ δ →
      (Tr C δ n F ↔ ZFSet.pair s (ZFSet.pair δ (ZFSet.pair n F)) ∈ D))
    (hA : ∀ β ∈ δ, β ∈ A → ∃ u ∈ S, u ⊆ s ∧ ZFSet.pair u β ∈ DA ∧
      ∃ q ∈ δ, ZFSet.pair (ZFSet.pair u β) q ∈ c)
    (hAu : ∀ u ∈ S, u ⊆ s → ∀ β ∈ o, ZFSet.pair u β ∈ DA → β ∈ A)
    (hq : ∃ q ∈ δ, ZFSet.pair (ZFSet.pair p o) q ∈ c) (j : ℕ) :
    ChosenAt Φ C' A' δ (zfNat j) ↔ ∃ i, j = f i ∧ ChosenAt Φ C A δ (zfNat i) := by
  have hδs := ho.isTransitive _ hδo
  have hm {u β : ZFSet.{u}} (hu : u ∈ S) (hβ : β ∈ insert o o) :
      ZFSet.pair u β ∈ ZFSet.prod S (insert o o) := ZFSet.pair_mem_prod.mpr ⟨hu, hβ⟩
  have hoo : o ∈ insert o o := ZFSet.mem_insert _ _
  have hi {u β u' β' x : ZFSet.{u}} (hu : u ∈ S) (hβ : β ∈ insert o o) (hu' : u' ∈ S)
      (hβ' : β' ∈ insert o o) (h : ZFSet.pair (ZFSet.pair u β) x ∈ c)
      (h' : ZFSet.pair (ZFSet.pair u' β') x ∈ c) : u = u' ∧ β = β' :=
    ZFSet.pair_inj.mp (hc.2 _ (hm hu hβ) _ (hm hu' hβ') x
      (ZFSet.pair_mem_prod.mp (hc.1.1 h)).2 h h')
  constructor
  · rintro ⟨F', hF', hT, hFA, hFδ⟩
    obtain ⟨n, hn, s', -, p', hp', hk, hσ', ⟨x, hx, hxc⟩, F, hF, hFδ', hD, hu⟩ :=
      (hC' _ (zfNat_mem_omega j) F' hF').mp hT
    obtain rfl : p' = p := by
      rcases (hA' x (hδs (hFδ hx))).mp (hFA hx) with h | ⟨u, hu, β, hβ, h, -⟩
      · exact (hi hp' hoo hp hoo hxc h).1
      · obtain ⟨-, rfl⟩ := hi hp' hoo hu (ZFSet.mem_insert_of_mem _ hβ) hxc h
        exact (ZFSet.mem_irrefl _ hβ).elim
    obtain rfl := (hσ s').mp hσ'
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨i, (hf i j).mp hk, F, hF, (hCD _ hn F hF hFδ').mpr hD, fun β hβ ↦ ?_, hFδ'⟩
    have hβo := hδs (hFδ' hβ)
    obtain ⟨u, huS, hus, y, hy, hyc⟩ := hu β hβ
    rcases (hA' y (hδs (hFδ hy))).mp (hFA hy) with h | ⟨u', hu', β', hβ', h, hD⟩
    · obtain ⟨-, rfl⟩ := hi huS (ZFSet.mem_insert_of_mem _ hβo) hp hoo hyc h
      exact (ZFSet.mem_irrefl _ hβo).elim
    · obtain ⟨rfl, rfl⟩ := hi huS (ZFSet.mem_insert_of_mem _ hβo) hu'
        (ZFSet.mem_insert_of_mem _ hβ') hyc h
      exact hAu u huS hus β hβ' hD
  · rintro ⟨i, rfl, F, hF, hT, hFA, hFδ⟩
    choose! u hu hus hD q hq' hqc using fun β hβ ↦ hA β (hFδ hβ) (hFA hβ)
    obtain ⟨r, hr, hrc⟩ := hq
    have hfin := (((hΦ F).mp hF).2.image q).insert r
    have hsub : ∀ x ∈ insert r (q '' {x | x ∈ F}), x ∈ δ := by
      rintro x (rfl | ⟨β, hβ, rfl⟩)
      exacts [hr, hq' β hβ]
    obtain ⟨F', hF', hF'm⟩ := hΦ.exists_eq hfin fun x hx ↦ hδs (hsub x hx)
    refine ⟨F', hF', (hC' _ (zfNat_mem_omega _) F' hF').mpr ⟨_, zfNat_mem_omega i, s, hs, p, hp,
      (hf i _).mpr rfl, (hσ s).mpr rfl, ⟨r, (hF'm r).mpr (.inl rfl), hrc⟩, F, hF, hFδ,
      (hCD _ (zfNat_mem_omega i) F hF hFδ).mp hT, fun β hβ ↦ ⟨u β, hu β hβ, hus β hβ, q β,
        (hF'm _).mpr (.inr ⟨β, hβ, rfl⟩), hqc β hβ⟩⟩, fun x hx ↦ ?_,
      fun x hx ↦ hsub x ((hF'm x).mp hx)⟩
    have hxF := (hF'm x).mp hx
    refine (hA' x (hδs (hsub x hxF))).mpr ?_
    rcases hxF with rfl | ⟨β, hβ, rfl⟩
    · exact .inl hrc
    · exact .inr ⟨u β, hu β hβ, β, hδs (hFδ hβ), hqc β hβ, hD β hβ⟩

/-- If only numbers of one column are chosen and they are split, then the numbers which belong to
them are split. -/
theorem splitsAt_of_column {f : ℕ → ℕ} (hf : Function.Injective f)
    (hch : ∀ j, ChosenAt Φ C' A' δ (zfNat j) ↔ ∃ i, j = f i ∧ ChosenAt Φ C A δ (zfNat i))
    (hH : ∀ i, ∀ l ∈ ZFSet.omega, Tr H' δ (zfNat (f i)) l → Tr H δ (zfNat i) l)
    (h : SplitsAt ZFSet.omega Φ C' H' A' δ) : SplitsAt ZFSet.omega Φ C H A δ := by
  intro hinf l hl m hm
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have key : ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ ChosenAt Φ C' A' δ n := by
    intro m hm
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    by_contra! hno
    have hfin : Set.Finite {i | ChosenAt Φ C A δ (zfNat i)} := by
      refine Set.Finite.of_finite_image ((Set.finite_Iic m).subset ?_) hf.injOn
      rintro _ ⟨i, hi, rfl⟩
      by_contra hlt
      exact hno _ (zfNat_mem_omega _) (zfNat_mem_iff.mpr (not_le.mp hlt))
        ((hch _).mpr ⟨i, rfl, hi⟩)
    obtain ⟨B, hB⟩ := hfin.bddAbove
    obtain ⟨n, hn, hBn, hc⟩ := hinf _ (zfNat_mem_omega B)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact (hB hc).not_gt (zfNat_mem_iff.mp hBn)
  obtain ⟨B, hB⟩ := ((Set.finite_Iic m).image f).bddAbove
  obtain ⟨n, hn, hBn, hT, hc⟩ := h key l hl _ (zfNat_mem_omega B)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨i, rfl, hi⟩ := (hch n).mp hc
  refine ⟨_, zfNat_mem_omega i, zfNat_mem_iff.mpr ?_, hH i l hl hT, hi⟩
  by_contra hlt
  exact (hB ⟨i, not_lt.mp hlt, rfl⟩).not_gt (zfNat_mem_iff.mp hBn)

/-- The restriction of a node to a smaller ordinal is a node. -/
theorem exists_restriction {M : Set ZFSet.{u}} [TransitiveModel M]
    (hT : IsBinarySouslinTreeIn M S) : ∀ s ∈ S, ∀ ε ∈ dom s, ∃ t ∈ S, dom t = ε ∧ t ⊆ s := by
  intro s hs ε hε
  refine ⟨_, hT.2.2.1 s hs ε hε, ?_, ZFSet.sep_subset⟩
  obtain ⟨α, hα, hsf⟩ := hT.1 s hs
  have hsd := dom_eq_of_isFunc hsf
  ext x
  rw [mem_dom]
  constructor
  · rintro ⟨y, hy⟩
    obtain ⟨-, γ, hγ, e, -, he⟩ := ZFSet.mem_sep.mp hy
    exact (ZFSet.pair_inj.mp he).1 ▸ hγ
  · intro hx
    have hxs : x ∈ dom s := hsd ▸ (isOrdinal_aleph1In.mem hα).isTransitive _ (hsd ▸ hε) hx
    obtain ⟨y, hy⟩ := mem_dom.mp hxs
    exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, x, hx, y, (ZFSet.pair_mem_prod.mp (hsf.1 hy)).2, rfl⟩⟩

/-- A generic branch has at most one node in each level. -/
theorem branch_unique (M : CTM.{u}) (hS : S ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (souslinTreePoset S hS hT) G) :
    ∀ t ∈ G, ∀ t' ∈ G, dom t = dom t' → t = t' := by
  have hle {s t : ZFSet.{u}} : (souslinTreePoset S hS hT).Le s t ↔ s ∈ S ∧ t ∈ S ∧ t ⊆ s :=
    souslinTreePoset_le_iff hS hT
  intro t ht t' ht' hdt
  obtain ⟨r, -, h, h'⟩ := hG.directed ht ht'
  obtain ⟨hr, ht, h⟩ := hle.mp h
  obtain ⟨-, ht', h'⟩ := hle.mp h'
  obtain ⟨α, -, hrf⟩ := hT.1 r hr
  have key {a b : ZFSet.{u}} (ha : a ∈ S) (har : a ⊆ r) (hbr : b ⊆ r) (hab : dom a = dom b) :
      a ⊆ b := fun z hz ↦ by
    obtain ⟨β, -, haf⟩ := hT.1 a ha
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (haf.1 hz)
    obtain ⟨y', hy'⟩ := mem_dom.mp (hab ▸ mem_dom.mpr ⟨y, hz⟩)
    rwa [(isFunction_of_isFunc hrf).2 x y y' (har hz) (hbr hy')]
  exact ZFSet.ext fun z ↦ ⟨fun hz ↦ key ht h h' hdt hz, fun hz ↦ key ht' h' h hdt.symm hz⟩

/-- A generic branch meets each level. -/
theorem branch_level (M : CTM.{u}) (hS : S ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (souslinTreePoset S hS hT) G) :
    ∀ γ ∈ aleph1In M.carrier, ∃ t ∈ G, dom t = γ := by
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have ho : (aleph1In M.carrier).IsOrdinal := isOrdinal_aleph1In
  have hle {s t : ZFSet.{u}} : (souslinTreePoset S hS hT).Le s t ↔ s ∈ S ∧ t ∈ S ∧ t ⊆ s :=
    souslinTreePoset_le_iff hS hT
  have hd : Definable2 M.carrier (fun s γ : ZFSet.{u} ↦ dom s = γ) :=
    (pureDelta0_dom_eq 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl
  intro γ hγ
  have hγM := trans h1 hγ
  obtain ⟨t, ht, ⟨ρ, hρ, rfl, hγt⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun t ↦ ∃ ρ ∈ aleph1In M.carrier, dom t = ρ ∧ γ ⊆ ρ) (by zfdef [hd]) fun q hq _ ↦ by
      have hq' := hT.isOrdinal_dom hq
      have hu := union_mem_aleph1In hq' hγ
      obtain ⟨s, hs, hsd, hqs⟩ := hT.2.2.2.2.1 q hq _ hu fun x hx ↦
        ZFSet.mem_union.mpr (.inl hx)
      exact ⟨s, hs, hle.mpr ⟨hs, hq, hqs⟩, _, hu, hsd, fun x hx ↦ ZFSet.mem_union.mpr (.inr hx)⟩
  rcases (ho.mem hγ).mem_trichotomous (ho.mem hρ) with h | h | h
  · obtain ⟨u, hu, hud, hut⟩ := exists_restriction hT t (hG.subset ht) γ h
    exact ⟨u, hG.upward ht hu (hle.mpr ⟨hG.subset ht, hu, hut⟩), hud⟩
  · exact ⟨t, ht, h.symm⟩
  · exact (ZFSet.mem_irrefl _ (hγt h)).elim

/-- **Forcing with a Souslin tree keeps the splitting diamond.** -/
theorem splittingDiamondIn_souslinTree (M : CTM.{u}) (hS : S ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (souslinTreePoset S hS hT) G) (hDP : SplittingDiamondIn M.carrier) :
    SplittingDiamondIn (M.extend _ hG).carrier := by
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have he := souslinTree_aleph1In_eq M hS hT hG
  have hle {s t : ZFSet.{u}} : (souslinTreePoset S hS hT).Le s t ↔ s ∈ S ∧ t ∈ S ∧ t ⊆ s :=
    souslinTreePoset_le_iff hS hT
  have hd : Definable2 M.carrier (fun s γ : ZFSet.{u} ↦ dom s = γ) :=
    (pureDelta0_dom_eq 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl
  have hΦe : finSubsetsIn (M.extend _ hG).carrier (aleph1In M.carrier) =
      finSubsetsIn M.carrier (aleph1In M.carrier) :=
    ZFSet.ext fun y ↦ (isFins_finSubsetsIn (hsub h1) y).trans (isFins_finSubsetsIn h1 y).symm
  intro C hC
  rw [he, hΦe]
  have hΦ := isFins_finSubsetsIn (M := M.carrier) h1
  have hΦM := finSubsetsIn_mem (M := M.carrier) h1
  have ho : (aleph1In M.carrier).IsOrdinal := isOrdinal_aleph1In
  generalize finSubsetsIn M.carrier (aleph1In M.carrier) = Φ at hΦ hΦM ⊢
  have hZ : ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega Φ) ∈ M.carrier :=
    prod_mem h1 (prod_mem hw hΦM)
  obtain ⟨D, hD, hDm, hCD⟩ := exists_decisions M _ hG hC hZ
  have hDm' : ∀ y ∈ S, ∀ z ∈ S, ∀ i, y ⊆ z → ZFSet.pair y i ∈ D → ZFSet.pair z i ∈ D :=
    fun y hy z hz i h ↦ hDm y z i (hle.mpr ⟨hz, hy, h⟩)
  obtain ⟨Γ, hΓ, hΓf, hΓs⟩ := exists_levels hS hT hD hDm'
  obtain rfl : finSubsetsIn M.carrier (aleph1In M.carrier) = Φ :=
    ZFSet.ext fun y ↦ (isFins_finSubsetsIn h1 y).trans (hΦ y).symm
  obtain ⟨k, hk, hkf, hki⟩ := exists_level_code hS hT
  obtain ⟨σ, hσ, hσf, hσs⟩ := exists_extensions hS hT hΓ hΓf fun δ hδ ↦ (hΓs δ hδ).1
  let o := aleph1In M.carrier
  let Φ := finSubsetsIn M.carrier o
  have hoi : insert o o ∈ M.carrier := insert_mem h1 h1
  have hoc : HasInjectionIn M.carrier (insert o o) o :=
    hasInjectionIn_of_mem_cardSuccIn h1 (isLimitOrdinal_aleph2In.2.2 _ aleph1In_mem_aleph2In)
  obtain ⟨c, hc, hci⟩ := hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In
    omega_subset_aleph1In hS hoi (hT.hasInjectionIn_aleph1 hS) hoc
  let C' := ZFSet.sep (fun z ↦ ∃ δ ∈ o, ∃ m ∈ ZFSet.omega.{u}, ∃ F ∈ Φ,
    z = ZFSet.pair δ (ZFSet.pair m F) ∧ Column S Φ o k σ c D δ m F)
      (ZFSet.prod o (ZFSet.prod ZFSet.omega Φ))
  have hC' : C' ∈ M.carrier := sep_mem_of_definable (by unfold Column; zfdef) hZ
  have hC'm {δ m F : ZFSet.{u}} (hδ : δ ∈ o) (hm : m ∈ ZFSet.omega) (hF : F ∈ Φ) :
      Tr C' δ m F ↔ Column S Φ o k σ c D δ m F := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hδ,
      ZFSet.pair_mem_prod.mpr ⟨hm, hF⟩⟩, δ, hδ, m, hm, F, hF, rfl, h⟩⟩
    rintro ⟨-, δ', -, m', -, F', -, h1, h⟩
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact h
  obtain ⟨H', hH', hHc, hsplit⟩ := hDP C' hC'
  -- The branch and the function read from its column.
  let b := genericSet (souslinTreePoset S hS hT) G
  have hb {t : ZFSet.{u}} : t ∈ b ↔ t ∈ G := mem_genericSet hG.subset
  have hbN : b ∈ (M.extend _ hG).carrier := genericSet_mem_genericExtension _ hG.toIsFilter
  have hdN : Definable2 (M.extend _ hG).carrier (fun s γ : ZFSet.{u} ↦ dom s = γ) :=
    (pureDelta0_dom_eq 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl
  let H := ZFSet.sep (fun z ↦ ∃ δ ∈ o, ∃ n ∈ ZFSet.omega.{u}, ∃ l ∈ ZFSet.omega.{u},
    z = ZFSet.pair δ (ZFSet.pair n l) ∧ ∃ t ∈ b, ∃ γ ∈ o, dom t = γ ∧ ZFSet.pair δ γ ∈ Γ ∧
      ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair t n) m ∈ k ∧ Tr H' δ m l)
    (ZFSet.prod o (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hH : H ∈ (M.extend _ hG).carrier := by
    have a1 := hsub h1
    have a2 := hsub hΓ
    have a3 := hsub hk
    have a4 := hsub hH'
    exact sep_mem_of_definable (by unfold Tr; zfdef [hdN])
      (prod_mem a1 (prod_mem omega_mem omega_mem))
  have hΓp {δ : ZFSet.{u}} (hδ : δ ∈ o) : ZFSet.pair δ (apply Γ δ) ∈ Γ :=
    pair_apply_mem (isFunction_of_isFunc hΓf) ((dom_eq_of_isFunc hΓf).symm ▸ hδ)
  have hHm {δ n l m t : ZFSet.{u}} (hδ : δ ∈ o) (hn : n ∈ ZFSet.omega) (hl : l ∈ ZFSet.omega)
      (ht : t ∈ G) (htd : dom t = apply Γ δ) (hm : m ∈ ZFSet.omega)
      (hkm : ZFSet.pair (ZFSet.pair t n) m ∈ k) : Tr H δ n l ↔ Tr H' δ m l := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hδ,
      ZFSet.pair_mem_prod.mpr ⟨hn, hl⟩⟩, δ, hδ, n, hn, l, hl, rfl, t, hb.mpr ht, _,
        apply_mem_codomain hΓf hδ, htd, hΓp hδ, m, hm, hkm, h⟩⟩
    rintro ⟨-, δ', -, n', -, l', -, h1, t', ht', γ, -, hγ, hΓγ, m', -, hkm', h⟩
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain rfl := branch_unique M hS hT hG t ht t' (hb.mp ht')
      (htd.trans ((apply_eq_of_mem (isFunction_of_isFunc hΓf) hΓγ).trans hγ.symm))
    rwa [(isFunction_of_isFunc hkf).2 _ _ _ hkm hkm']
  have hkp {t n : ZFSet.{u}} (ht : t ∈ S) (hn : n ∈ ZFSet.omega) :
      ∃ m ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair t n) m ∈ k := by
    have hz := ZFSet.pair_mem_prod.mpr ⟨ht, hn⟩
    exact ⟨_, apply_mem_codomain hkf hz, pair_apply_mem (isFunction_of_isFunc hkf)
      ((dom_eq_of_isFunc hkf).symm ▸ hz)⟩
  have hup : ∀ t ∈ G, ∀ u ∈ S, u ⊆ t → u ∈ G := fun t ht u hu h ↦
    hG.upward ht hu (hle.mpr ⟨hG.subset ht, hu, h⟩)
  have hset {D' z t : ZFSet.{u}} (hm : ∀ p q z, (souslinTreePoset S hS hT).Le q p →
      ZFSet.pair p z ∈ D' → ZFSet.pair q z ∈ D') (ht : t ∈ G) (h : Settles S D' t z)
      (hz : ∃ p ∈ G, ZFSet.pair p z ∈ D') : ZFSet.pair t z ∈ D' := by
    obtain ⟨p, hp, hpz⟩ := hz
    obtain ⟨r, -, hrt, hrp⟩ := hG.directed ht hp
    exact h.resolve_right fun h ↦ h r (hle.mp hrt).1 (hle.mp hrt).2.2 (hm p r z hrp hpz)
  refine ⟨H, hH, fun δ hδ n hn ↦ ?_, fun A hA hAo E hE hEc ↦ ?_⟩
  · -- The branch meets the level.
    obtain ⟨t, ht, htd⟩ := branch_level M hS hT hG _ (apply_mem_codomain hΓf hδ)
    obtain ⟨m, hm, hkm⟩ := hkp (hG.subset ht) hn
    obtain ⟨l, hl, hl', hu⟩ := hHc δ hδ m hm
    exact ⟨l, hl, (hHm hδ hn hl ht htd hm hkm).mpr hl',
      fun l' hl'' h ↦ hu l' hl'' ((hHm hδ hn hl'' ht htd hm hkm).mp h)⟩
  obtain ⟨E₀, hE₀, hE₀c, hE₀E⟩ := ccc_club_contains_ground_club M _
    (souslinTreePoset_hasCCC _ hS hT) hG hE hEc
  obtain ⟨DA, hDA, hDAm, hDAA⟩ := exists_decisions M _ hG hA h1
  obtain ⟨E₁, hE₁, hE₁c, hE₁s⟩ := exists_club_settled hS hT hDA
    (fun y hy z hz i h ↦ hDAm y z i (hle.mpr ⟨hz, hy, h⟩)) hc hci.1
    fun x hx ↦ ZFSet.mem_insert_of_mem _ hx
  have hE₂ := inter_mem hE₀ hE₁
  have hE₂c := isClubIn_inter hE₀ hE₁ hE₀c hE₁c
  have hPo := powersetIn_mem h1
  let Q (s : ZFSet.{u}) : Prop := ∃ p ∈ S, ∃ δ ∈ E₀ ∩ E₁, (∃ q ∈ δ,
    ZFSet.pair (ZFSet.pair p o) q ∈ c) ∧ (∃ ε ∈ δ, dom p = ε) ∧ ZFSet.pair (ZFSet.pair δ p) s ∈ σ ∧
      ∃ A' ∈ powersetIn M.carrier o, IsCoded S o c DA p A' ∧ SplitsAt ZFSet.omega Φ C' H' A' δ
  have hQ : Definable1 M.carrier Q := by
    unfold Q IsCoded SplitsAt ChosenAt Tr
    zfdef [hd]
  have hσp {δ p : ZFSet.{u}} (hδ : δ ∈ o) (hp : p ∈ S) :
      ZFSet.pair (ZFSet.pair δ p) (apply σ (ZFSet.pair δ p)) ∈ σ :=
    pair_apply_mem (isFunction_of_isFunc hσf)
      ((dom_eq_of_isFunc hσf).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hδ, hp⟩)
  obtain ⟨s, hsG, ⟨p, hp, δ, hδ, hq, ⟨_, hpδ, rfl⟩, hσδ, A', -, hA'c, hA's⟩, -⟩ :=
    hG.meets_definable_denseBelow hG.one_mem hQ fun p hp _ ↦ by
      have hpM := trans hS hp
      let A' := ZFSet.sep (fun x ↦ ZFSet.pair (ZFSet.pair p o) x ∈ c ∨
        ∃ u ∈ S, ∃ β ∈ o, ZFSet.pair (ZFSet.pair u β) x ∈ c ∧ ZFSet.pair u β ∈ DA) o
      have hA' : A' ∈ M.carrier := sep_mem_of_definable (by zfdef) h1
      have hz := ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.mem_insert o o⟩
      have hr := apply_mem_codomain hci.1 hz
      obtain ⟨h3, h4⟩ := isClubIn_above (M := M.carrier) hr
      obtain ⟨h5, h6⟩ := isClubIn_above (M := M.carrier) (hT.isOrdinal_dom hp)
      have h7 := inter_mem h3 h5
      obtain ⟨δ, hδ, hs⟩ := hsplit A' hA' ZFSet.sep_subset _ (inter_mem hE₂ h7)
        (isClubIn_inter hE₂ h7 hE₂c (isClubIn_inter h3 h5 h4 h6))
      obtain ⟨hδ, hδ'⟩ := ZFSet.mem_inter.mp hδ
      obtain ⟨hδr, hδp⟩ := ZFSet.mem_inter.mp hδ'
      obtain ⟨hδo, hδr⟩ := ZFSet.mem_sep.mp hδr
      have hδp := (ZFSet.mem_sep.mp hδp).2
      have hsS := apply_mem_codomain hσf (ZFSet.pair_mem_prod.mpr ⟨hδo, hp⟩)
      exact ⟨_, hsS, hle.mpr ⟨hsS, hp, (hσs δ hδo p hp hδp).2⟩, p, hp, δ, hδ,
        ⟨_, hδr, pair_apply_mem (isFunction_of_isFunc hci.1)
          ((dom_eq_of_isFunc hci.1).symm ▸ hz)⟩, ⟨_, hδp, rfl⟩, hσp hδo hp, A',
        (mem_powersetIn h1).mpr ⟨hA', ZFSet.sep_subset⟩,
        fun x hx ↦ ZFSet.mem_sep.trans (and_iff_right hx), hs⟩
  obtain ⟨hδ0, hδ1⟩ := ZFSet.mem_inter.mp hδ
  have hδo := hE₀c.1 hδ0
  have hsS : s ∈ S := hG.subset hsG
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hσf) hσδ
  obtain ⟨hsd, hps⟩ := hσs δ hδo p hp hpδ
  generalize apply σ (ZFSet.pair δ p) = s at *
  have hf (i : ℕ) : ∃ j : ℕ, ZFSet.pair (ZFSet.pair s (zfNat i)) (zfNat j) ∈ k := by
    obtain ⟨m, hm, h⟩ := hkp hsS (zfNat_mem_omega i)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨j, h⟩
  choose f hf using hf
  refine ⟨δ, hE₀E hδ0, splitsAt_of_column (f := f) (fun i j hij ↦ zfNat_injective
    (hki s hsS s hsS rfl _ (zfNat_mem_omega i) _ (zfNat_mem_omega j) _ (hf i)
      (hij ▸ hf j)).2) (chosenAt_column ho hδo (isFins_finSubsetsIn h1) hci hp hsS
        (fun m hm F hF ↦ hC'm hδo hm hF) (fun i j ↦ ⟨fun h ↦ zfNat_injective
          ((isFunction_of_isFunc hkf).2 _ _ _ h (hf i)), fun h ↦ h ▸ hf i⟩)
        (fun t ↦ ⟨fun h ↦ (isFunction_of_isFunc hσf).2 _ _ _ h hσδ, fun h ↦ h ▸ hσδ⟩) hA'c
        (fun n hn F hF hFδ ↦ ?_) (fun β hβ hβA ↦ ?_) (fun u hu hus β hβ h ↦ ?_) hq)
      (fun i l hl h ↦ (hHm hδo (zfNat_mem_omega i) hl hsG hsd (zfNat_mem_omega _) (hf i)).mpr h)
      hA's⟩
  · have hz := ZFSet.pair_mem_prod.mpr ⟨hδo, ZFSet.pair_mem_prod.mpr ⟨hn, hF⟩⟩
    exact (hCD _ hz).trans ⟨hset hDm hsG ((hΓs δ hδo).2 s hsS hsd n hn F hF hFδ),
      fun h ↦ ⟨s, hsG, h⟩⟩
  · obtain ⟨ε, hε, h⟩ := hE₁s δ hδ1 β hβ
    obtain ⟨t, ht, htd, hts⟩ := exists_restriction hT s hsS ε (hsd ▸ (hΓs δ hδo).1 hε)
    obtain ⟨h, h'⟩ := h t ht htd
    exact ⟨t, ht, hts, hset hDAm (hup s hsG t ht hts) h
      ((hDAA β (ho.isTransitive _ hδo hβ)).mp hβA), h'⟩
  · exact (hDAA β hβ).mpr ⟨u, hup s hsG u hu hus, h⟩

/-- An extension without new `ω₁`-sequences keeps the splitting diamond. -/
theorem _root_.TopologyByExample.Forcing.NoNewAleph1Sequences.splittingDiamondIn
    {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (h : NoNewAleph1Sequences M N) (hDP : SplittingDiamondIn M) : SplittingDiamondIn N := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hΦe : finSubsetsIn N (aleph1In M) = finSubsetsIn M (aleph1In M) :=
    ZFSet.ext fun y ↦ (isFins_finSubsetsIn (h.subset h1) y).trans
      (isFins_finSubsetsIn h1 y).symm
  have hΦM := finSubsetsIn_mem (M := M) h1
  have hwW : ZFSet.omega.{u} ⊆ aleph1In M := omega_subset_aleph1In
  have hWW := hasInjectionIn_of_subset h1 fun _ h ↦ h
  let Z := ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega (finSubsetsIn M (aleph1In M)))
  have hZ : Z ∈ M := prod_mem h1 (prod_mem hw hΦM)
  have hZi : HasInjectionIn M Z (aleph1In M) :=
    hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In hwW h1 (prod_mem hw hΦM) hWW
      (hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In hwW hw hΦM
        (hasInjectionIn_of_subset hw hwW)
        (hasInjectionIn_finSubsetsIn h1 h1 isCardinalIn_aleph1In hwW hWW))
  have hdown {Y Z : ZFSet.{u}} (hY : Y ∈ N) (hZ : Z ∈ M) (hYZ : Y ⊆ Z)
      (hi : HasInjectionIn M Z (aleph1In M)) : Y ∈ M :=
    (h.small_mem hY hZ hYZ (hasInjectionIn_trans hY (h.subset hZ) aleph1In_mem
      (hasInjectionIn_of_subset hY hYZ) (h.aleph1In_eq.symm ▸ h.up hi))).1
  intro C hC
  rw [h.aleph1In_eq, hΦe]
  obtain ⟨H, hH, hHc, hs⟩ := hDP (C ∩ Z)
    (hdown (inter_mem hC (h.subset hZ)) hZ (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hZi)
  refine ⟨H, h.subset hH, hHc, fun A hA hAo E hE hEc ↦ ?_⟩
  unfold IsClubIn at hEc
  rw [h.aleph1In_eq] at hEc
  obtain ⟨δ, hδ, hsδ⟩ := hs A (hdown hA h1 hAo hWW) hAo E (hdown hE h1 hEc.1 hWW) hEc
  have hch {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
      ChosenAt (finSubsetsIn M (aleph1In M)) (C ∩ Z) A δ n ↔
        ChosenAt (finSubsetsIn M (aleph1In M)) C A δ n := by
    refine exists_congr fun s ↦ and_congr_right fun hs ↦ and_congr_left fun _ ↦ ?_
    exact ⟨fun h ↦ (ZFSet.mem_inter.mp h).1, fun h ↦ ZFSet.mem_inter.mpr ⟨h,
      ZFSet.pair_mem_prod.mpr ⟨hEc.1 hδ, ZFSet.pair_mem_prod.mpr ⟨hn, hs⟩⟩⟩⟩
  refine ⟨δ, hδ, fun hinf l hl m hm ↦ ?_⟩
  obtain ⟨n, hn, hmn, h2, h3⟩ := hsδ (fun m hm ↦ by
    obtain ⟨n, hn, hmn, h⟩ := hinf m hm
    exact ⟨n, hn, hmn, (hch hn).mpr h⟩) l hl m hm
  exact ⟨n, hn, hmn, h2, (hch hn).mp h3⟩

/-- **The last step keeps the splitting diamond.** -/
theorem _root_.TopologyByExample.Forcing.LastStep.splittingDiamondIn {W N : CTM.{u}}
    (h : LastStep W N) (hW : SplittingDiamondIn W.carrier) : SplittingDiamondIn N.carrier := by
  cases h with
  | refl => exact hW
  | souslinTree hS hT hG => exact splittingDiamondIn_souslinTree W hS hT hG hW
  | collapse hG => exact (collapseAleph2_noNewAleph1Sequences W _ hG).splittingDiamondIn hW

end TopologyByExample.Forcing.DiamondModels
