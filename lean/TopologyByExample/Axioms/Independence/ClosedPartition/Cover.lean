/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.DominatingSentence
public import TopologyByExample.Forcing.Cohen.Dominating
public import TopologyByExample.Forcing.Sequence.BinaryAll

/-!
# A new tree disjoint from countably many trees

Let `X` be a set of finite binary sequences in a generic extension by a forcing that is
`ω ^ ω`-bounding, and let `c` be a countable set of binary trees of the ground model. If any two
members of `X` are comparable when their lengths are, then either `X` is a subset of a member of
`c`, or the length at which the segments of members of `X` leave the `i`-th tree of `c` is bounded
by a function of the ground model. In the second case the sequences that respect this function form
a tree of the ground model that contains `X` and has no branch in common with a member of `c`.
A condition decides which of these cases holds.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ClosedPartition

open TransitiveModel

/-- Separation with a bounded formula and a list of parameters. -/
theorem sep_mem {M : Set ZFSet.{u}} [TransitiveModel M] {P : (ℕ → ZFSet.{u}) → Prop}
    (hP : PureDelta0 P) (l : List ZFSet.{u}) (hl : ∀ p ∈ l, p ∈ M) {a : ZFSet.{u}} (ha : a ∈ M) :
    ZFSet.sep (fun x ↦ P (envCons x (envOfList l))) a ∈ M :=
  sep_mem_of_definable (hP.toDefinable1 l hl) ha

/-- Two sets of sequences have only common members undefined somewhere below a fixed length. -/
def Apart (S T : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega.{u}, ∀ s ∈ S, s ∈ T → ∃ j ∈ n, j ∉ dom s

/-- A set of binary sequences closed under initial segments. -/
def IsTree (T : ZFSet.{u}) : Prop :=
  T ⊆ rndBinSeqs.{u} ∧ ∀ s ∈ T, ∀ t ∈ rndBinSeqs.{u}, t ⊆ s → t ∈ T

/-- The condition `q` is incompatible with every condition that `R` assigns to a sequence
outside `S`. -/
def Block (P le R q S : ZFSet.{u}) : Prop :=
  ∀ s ∈ rndBinSeqs.{u}, s ∉ S → ∀ t ∈ P, ZFSet.pair s t ∈ R →
    ¬ ∃ r ∈ P, ZFSet.pair r q ∈ le ∧ ZFSet.pair r t ∈ le

/-- The condition `q` is below conditions that `R` assigns to incomparable sequences. -/
def Clash (P le R q : ZFSet.{u}) : Prop :=
  ∃ s ∈ rndBinSeqs.{u}, ∃ s' ∈ rndBinSeqs.{u}, (∀ i ∈ dom s, i ∈ dom s') ∧ ¬ s ⊆ s' ∧
    (∃ t ∈ P, ZFSet.pair s t ∈ R ∧ ZFSet.pair q t ∈ le) ∧
      ∃ t ∈ P, ZFSet.pair s' t ∈ R ∧ ZFSet.pair q t ∈ le

theorem Apart.symm {S T : ZFSet.{u}} (h : Apart S T) : Apart T S :=
  let ⟨n, hn, h⟩ := h
  ⟨n, hn, fun s hs hs' ↦ h s hs' hs⟩

/-- Sequences with a common extension are comparable. -/
theorem subset_of_dom {s t r : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) (hr : r ∈ rndBinSeqs.{u})
    (hsr : s ⊆ r) (htr : t ⊆ r) (h : ∀ i ∈ dom s, i ∈ dom t) : s ⊆ t := by
  intro p hp
  obtain ⟨n, _, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨m, _, hg⟩ := mem_finSeqs.mp hr
  obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
  obtain ⟨b', hb'⟩ := mem_dom.mp (h a (mem_dom.mpr ⟨b, hp⟩))
  have hF := isFunction_of_isFunc hg
  have he : b = b' := (apply_eq_of_mem hF (hsr hp)).symm.trans (apply_eq_of_mem hF (htr hb'))
  exact he ▸ hb'

theorem block_def (i q S : ℕ) (b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∀ s ∈ ρ b, s ∉ ρ S → ∀ t ∈ ρ i, ZFSet.pair s t ∈ ρ (i + 2) →
      ¬ ∃ r ∈ ρ i, ZFSet.pair r (ρ q) ∈ ρ (i + 1) ∧ ZFSet.pair r t ∈ ρ (i + 1)) :=
  PureDelta0.ball b ((PureDelta0.mem 0 (S + 1)).not.imp
    (PureDelta0.ball (i + 1) ((PureDelta0.pair_mem 1 0 (i + 4)).imp
      (PureDelta0.bex (i + 2) ((PureDelta0.pair_mem 0 (q + 3) (i + 4)).and
        (PureDelta0.pair_mem 0 1 (i + 4)))).not)))

section Extension

variable {M : Set ZFSet.{u}} [TransitiveModel M] {poset : ForcingPoset M} {G : Set ZFSet.{u}}
  {R K p : ZFSet.{u}}

theorem Block.mono {q r : ZFSet.{u}} (h : Block poset.P poset.le R q K)
    (hr : ZFSet.pair r q ∈ poset.le) : Block poset.P poset.le R r K :=
  fun s hs hsK t ht hst ⟨a, ha, har, hat⟩ ↦
    h s hs hsK t ht hst ⟨a, ha, poset.le_trans har hr, hat⟩

/-- A ground model set that contains all the sequences of the generic set is forced to. -/
theorem exists_block (hG : IsGeneric poset G) (hR : R ∈ M) (hK : K ∈ M) (hp : p ∈ G)
    (h : ∀ s ∈ rndBinSeqs.{u}, (∃ t ∈ G, ZFSet.pair s t ∈ R) → s ∈ K) :
    ∃ q ∈ G, ZFSet.pair q p ∈ poset.le ∧ Block poset.P poset.le R q K := by
  let D := ZFSet.sep (fun q ↦ Block poset.P poset.le R q K ∨ ∃ s ∈ rndBinSeqs.{u}, s ∉ K ∧
    ∃ t ∈ poset.P, ZFSet.pair s t ∈ R ∧ ZFSet.pair q t ∈ poset.le) poset.P
  have hD : D ∈ M := sep_mem ((block_def 1 0 4 5).or (PureDelta0.bex 5
      ((PureDelta0.mem 0 5).not.and (PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 5).and
        (PureDelta0.pair_mem 2 0 4))))))
    [poset.P, poset.le, R, K, rndBinSeqs]
    (by simp [poset.P_mem, poset.le_mem, hR, hK, rndBinSeqs_mem]) poset.P_mem
  have hd : poset.IsDense D := by
    intro q hq
    by_cases hb : Block poset.P poset.le R q K
    · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inl hb⟩, poset.le_refl q hq⟩
    · simp only [Block, not_forall, not_not] at hb
      obtain ⟨s, hs, hsK, t, ht, hst, r, hr, hrq, hrt⟩ := hb
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, Or.inr ⟨s, hs, hsK, t, ht, hst, hrt⟩⟩, hrq⟩
  obtain ⟨q, hq, hqD⟩ := hG.meets_dense D hD hd
  rcases (ZFSet.mem_sep.mp hqD).2 with hb | ⟨s, hs, hsK, t, ht, hst, hqt⟩
  · obtain ⟨r, hr, hrq, hrp⟩ := hG.directed hq hp
    exact ⟨r, hr, hrp, hb.mono hrq⟩
  · exact (hsK (h s hs ⟨t, hG.upward hq ht hqt, hst⟩)).elim

end Extension

/-- A finite binary sequence and its length. -/
theorem exists_dom {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) : ∃ n : ℕ, dom s = zfNat n := by
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  exact ⟨m, dom_eq_of_isFunc hf⟩

theorem zfNat_subset {m n : ℕ} (h : m ≤ n) : zfNat.{u} m ⊆ zfNat n := by
  intro x hx
  obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hx)
  exact zfNat_mem_iff.mpr ((zfNat_mem_iff.mp hx).trans_le h)

theorem le_of_zfNat_subset {m n : ℕ} (h : zfNat.{u} m ⊆ zfNat n) : m ≤ n := by
  by_contra! hn
  exact lt_irrefl n (zfNat_mem_iff.mp (h (zfNat_mem_iff.mpr hn)))

/-- The graph of a function on the natural numbers. -/
theorem graph_props {g : ZFSet.{u}} (γ : ℕ → ℕ) (hg : ∀ p, p ∈ g ↔ ∃ i : ℕ,
    p = ZFSet.pair (zfNat i) (zfNat (γ i))) :
    ZFSet.IsFunc ZFSet.omega ZFSet.omega g ∧ ∀ i, apply g (zfNat i) = zfNat (γ i) := by
  have hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega g := by
    refine ⟨fun p hp ↦ ?_, fun x hx ↦ ?_⟩
    · obtain ⟨i, rfl⟩ := (hg p).mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hx
      refine ⟨zfNat (γ i), (hg _).mpr ⟨i, rfl⟩, fun y hy ↦ ?_⟩
      obtain ⟨j, hj⟩ := (hg _).mp hy
      obtain ⟨h₁, rfl⟩ := ZFSet.pair_inj.mp hj
      rw [zfNat_injective h₁]
  exact ⟨hf, fun i ↦ apply_eq_of_mem (isFunction_of_isFunc hf) ((hg _).mpr ⟨i, rfl⟩)⟩

/-- In a bounding extension a coherent set of sequences is either a subset of one of countably many
given trees or a subset of a tree in the ground model that is apart from all of them. -/
theorem exists_tree {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] (hMN : M ⊆ N)
    (hbound : ∀ g ∈ omegaFunsIn N, ∃ f ∈ omegaFunsIn M, EventuallyLe g f)
    {c X : ZFSet.{u}} (hc : c ∈ M) (hcc : IsCountableIn M c) (hne : c.Nonempty)
    (hct : ∀ S ∈ c, IsTree S) (hX : X ∈ N) (hXB : X ⊆ rndBinSeqs)
    (hcoh : ∀ s ∈ X, ∀ s' ∈ X, (∀ i ∈ dom s, i ∈ dom s') → s ⊆ s') :
    ∃ K ∈ M, IsTree K ∧ X ⊆ K ∧ (K ∈ c ∨ ∀ S ∈ c, Apart K S) := by
  classical
  by_cases hsub : ∃ S ∈ c, X ⊆ S
  · obtain ⟨S, hS, h⟩ := hsub
    exact ⟨S, TransitiveModel.trans hc hS, hct S hS, h, Or.inl hS⟩
  push Not at hsub
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hwN : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨e, he, hef, hes⟩ := ((isCountableIn_iff_empty_or_surj hc).mp hcc).resolve_left
    (by rintro rfl; exact ZFSet.not_nonempty_empty hne)
  have heF := isFunction_of_isFunc hef
  let Good (i n : ZFSet.{u}) : Prop := ∀ S ∈ c, ZFSet.pair i S ∈ e →
    ∀ t ∈ S, (∃ s ∈ X, t ⊆ s) → ∃ j ∈ n, j ∉ dom t
  have hex (i : ℕ) : ∃ n : ℕ, Good (zfNat i) (zfNat n) := by
    have hdom : zfNat i ∈ dom e := (dom_eq_of_isFunc hef).symm ▸ zfNat_mem_omega i
    have hS : apply e (zfNat i) ∈ c := apply_mem_codomain hef (zfNat_mem_omega i)
    obtain ⟨s, hs, hsS⟩ : ∃ s ∈ X, s ∉ apply e (zfNat i) := by
      by_contra! h
      exact hsub _ hS h
    obtain ⟨n, hn⟩ := exists_dom (hXB hs)
    refine ⟨n, fun S _ hiS t ht ⟨r, hr, htr⟩ ↦ ?_⟩
    obtain rfl := apply_eq_of_mem heF hiS
    by_contra! hall
    have hst : ∀ j ∈ dom s, j ∈ dom t := fun j hj ↦ hall j (hn ▸ hj)
    have hsr : s ⊆ r := hcoh s hs r hr fun j hj ↦ by
      obtain ⟨b, hb⟩ := mem_dom.mp (hst j hj)
      exact mem_dom.mpr ⟨b, htr hb⟩
    exact hsS ((hct _ hS).2 t ht s (hXB hs) (subset_of_dom (hXB hs) (hXB hr) hsr htr hst))
  let γ (i : ℕ) : ℕ := Nat.find (hex i)
  let g := ZFSet.sep (fun p ↦ ∃ i ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, p = ZFSet.pair i n ∧
    (∀ S ∈ c, ZFSet.pair i S ∈ e → ∀ t ∈ S, (∃ s ∈ X, t ⊆ s) → ∃ j ∈ n, j ∉ dom t) ∧
    ∀ m ∈ n, ¬ ∀ S ∈ c, ZFSet.pair i S ∈ e → ∀ t ∈ S, (∃ s ∈ X, t ⊆ s) → ∃ j ∈ m, j ∉ dom t)
      (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hgood (i n k : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∀ S ∈ ρ (k + 1), ZFSet.pair (ρ i) S ∈ ρ (k + 2) →
        ∀ t ∈ S, (∃ s ∈ ρ (k + 3), t ⊆ s) → ∃ j ∈ ρ n, j ∉ dom t) :=
    PureDelta0.ball (k + 1) ((PureDelta0.pair_mem (i + 1) 0 (k + 3)).imp
      (PureDelta0.ball 0 ((PureDelta0.bex (k + 5) (PureDelta0.subset 1 0)).imp
        (PureDelta0.bex (n + 2) (PureDelta0.mem_dom 0 1).not))))
  have hgN : g ∈ N := sep_mem (PureDelta0.bex 1 (PureDelta0.bex 2
      ((PureDelta0.isPair 1 0 2).and ((hgood 1 0 3).and
        (PureDelta0.ball 0 (hgood 2 0 4).not)))))
    [ZFSet.omega, c, e, X] (by simp [hwN, hMN hc, hMN he, hX]) (prod_mem hwN hwN)
  have hgm (p : ZFSet.{u}) : p ∈ g ↔ ∃ i : ℕ, p = ZFSet.pair (zfNat i) (zfNat (γ i)) := by
    constructor
    · intro hp
      obtain ⟨_, i, hi, n, hn, rfl, h₁, h₂⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have : γ i = n := (Nat.find_eq_iff (hex i)).mpr
        ⟨h₁, fun m hm ↦ h₂ _ (zfNat_mem_iff.mpr hm)⟩
      exact ⟨i, by rw [this]⟩
    · rintro ⟨i, rfl⟩
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩,
        _, zfNat_mem_omega _, _, zfNat_mem_omega _, rfl, Nat.find_spec (hex i), fun m hm ↦ ?_⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hm)
      exact Nat.find_min (hex i) (zfNat_mem_iff.mp hm)
  obtain ⟨hgf, hga⟩ := graph_props γ hgm
  obtain ⟨f, hf, N₁, hN₁, hle⟩ := hbound g (mem_omegaFunsIn.mpr ⟨hgN, hgf⟩)
  obtain ⟨hfM, hff⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨N₁, rfl⟩ := mem_omega_iff.mp hN₁
  let k := (Finset.range N₁).sup γ
  let K := ZFSet.sep (fun s ↦ ∀ i ∈ ZFSet.omega.{u}, ∀ S ∈ c, ZFSet.pair i S ∈ e →
    ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair i n ∈ f → ∀ t ∈ S, t ⊆ s →
      (∃ j ∈ n, j ∉ dom t) ∨ ∃ j ∈ zfNat.{u} k, j ∉ dom t) rndBinSeqs
  have hK : K ∈ M := sep_mem (PureDelta0.ball 1 (PureDelta0.ball 3
      ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.ball 3 ((PureDelta0.pair_mem 2 0 7).imp
        (PureDelta0.ball 1 ((PureDelta0.subset 0 4).imp
          ((PureDelta0.bex 1 (PureDelta0.mem_dom 0 1).not).or
            (PureDelta0.bex 9 (PureDelta0.mem_dom 0 1).not)))))))))
    [ZFSet.omega, c, e, f, zfNat k]
    (by simp [hw, hc, he, hfM, TransitiveModel.trans hw (zfNat_mem_omega k)]) rndBinSeqs_mem
  refine ⟨K, hK, ⟨ZFSet.sep_subset, fun s hs t ht hts ↦ ?_⟩, fun s hs ↦ ?_, Or.inr fun S hS ↦ ?_⟩
  · refine ZFSet.mem_sep.mpr ⟨ht, fun i hi S hS hiS n hn hin r hr hrt ↦ ?_⟩
    exact (ZFSet.mem_sep.mp hs).2 i hi S hS hiS n hn hin r hr fun _ hx ↦ hts (hrt hx)
  · refine ZFSet.mem_sep.mpr ⟨hXB hs, fun i hi S hS hiS n _ hin t ht hts ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j, hj, hjt⟩ := Nat.find_spec (hex i) S hS hiS t ht ⟨s, hs, hts⟩
    by_cases h : N₁ ≤ i
    · have := hle _ (zfNat_mem_omega i) (zfNat_subset h)
      rw [hga, apply_eq_of_mem (isFunction_of_isFunc hff) hin] at this
      exact Or.inl ⟨j, this hj, hjt⟩
    · exact Or.inr ⟨j, zfNat_subset
        (Finset.le_sup (f := γ) (Finset.mem_range.mpr (not_le.mp h))) hj, hjt⟩
  · obtain ⟨i, hi, hiS⟩ := hes S hS
    have hn := apply_mem_codomain hff hi
    have hin := pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hi)
    obtain ⟨n, hn'⟩ := mem_omega_iff.mp hn
    refine ⟨zfNat (max n k), zfNat_mem_omega _, fun s hs hsS ↦ ?_⟩
    rcases (ZFSet.mem_sep.mp hs).2 i hi S hS hiS _ hn hin s hsS fun _ h ↦ h with
      ⟨j, hj, h⟩ | ⟨j, hj, h⟩
    · exact ⟨j, zfNat_subset (le_max_left n k) (hn' ▸ hj), h⟩
    · exact ⟨j, zfNat_subset (le_max_right n k) hj, h⟩

/-- Below every condition a relation between sequences and conditions is decided in one of three
ways: it clashes, it lies in one of countably many given trees, or it lies in a new tree apart
from them. -/
theorem exists_extension (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hbound : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric poset G),
      ∀ g ∈ omegaFunsIn (M.extend poset hG).carrier, ∃ f ∈ omegaFunsIn M.carrier,
        EventuallyLe g f)
    {c R p : ZFSet.{u}} (hc : c ∈ M.carrier) (hcc : IsCountableIn M.carrier c) (hne : c.Nonempty)
    (hct : ∀ S ∈ c, IsTree S) (hR : R ∈ M.carrier) (hp : p ∈ poset.P) :
    ∃ q ∈ poset.P, ZFSet.pair q p ∈ poset.le ∧ (Clash poset.P poset.le R q ∨
      ∃ K ∈ M.carrier, IsTree K ∧ Block poset.P poset.le R q K ∧
        (K ∈ c ∨ ∀ S ∈ c, Apart K S)) := by
  obtain ⟨G, hG, hpG⟩ := exists_generic M poset hp
  let N := (M.extend poset hG).carrier
  have hMN : M.carrier ⊆ N := fun _ hx ↦ subset_genericExtension poset hG.one_mem hx
  have hGN : genericSet poset G ∈ N := genericSet_mem_genericExtension poset hG.toIsFilter
  let X := ZFSet.sep (fun s ↦ ∃ t ∈ genericSet poset G, ZFSet.pair s t ∈ R) rndBinSeqs
  have hX : X ∈ N := sep_mem (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3))
    [genericSet poset G, R] (by simp [hGN, hMN hR]) rndBinSeqs_mem
  have hXm {s : ZFSet.{u}} : s ∈ X ↔ s ∈ rndBinSeqs ∧ ∃ t ∈ G, ZFSet.pair s t ∈ R := by
    simp only [X, ZFSet.mem_sep, mem_genericSet fun _ h ↦ hG.subset h]
  by_cases hcoh : ∀ s ∈ X, ∀ s' ∈ X, (∀ i ∈ dom s, i ∈ dom s') → s ⊆ s'
  · obtain ⟨K, hK, hKt, hXK, h⟩ :=
      exists_tree hMN (hbound G hG) hc hcc hne hct hX ZFSet.sep_subset hcoh
    obtain ⟨q, hq, hqp, hb⟩ := exists_block hG hR hK hpG fun s hs h ↦ hXK (hXm.mpr ⟨hs, h⟩)
    exact ⟨q, hG.subset hq, hqp, Or.inr ⟨K, hK, hKt, hb, h⟩⟩
  · push Not at hcoh
    obtain ⟨s, hs, s', hs', hd, hn⟩ := hcoh
    obtain ⟨hs, t, ht, hst⟩ := hXm.mp hs
    obtain ⟨hs', t', ht', hst'⟩ := hXm.mp hs'
    obtain ⟨r, hr, hrt, hrt'⟩ := hG.directed ht ht'
    obtain ⟨q, hq, hqr, hqp⟩ := hG.directed hr hpG
    exact ⟨q, hG.subset hq, hqp, Or.inl ⟨s, hs, s', hs', hd, hn,
      ⟨t, hG.subset ht, hst, poset.le_trans hqr hrt⟩,
      t', hG.subset ht', hst', poset.le_trans hqr hrt'⟩⟩

end TopologyByExample.Forcing.ClosedPartition
