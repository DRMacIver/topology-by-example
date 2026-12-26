/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergentCompacta.Internal
public import TopologyByExample.Theorems.ConvergentCompacta.Traces
public import TopologyByExample.Forcing.IndependentSplitting.Bridge
import all TopologyByExample.Forcing.IndependentSplitting.Bridge

/-!
# Node systems without convergent sequences in the universe

In the universe of all sets the internal form of the principle is the statement that the space of
some node system has no nontrivial convergent sequence. So this statement is certified consistent
with ZFC once the principle holds in a countable transitive model.

The proof of `exists_codes_univ_iff` repeats that of
`IndependentSplitting.independentSplittingIn_univ` for an arbitrary property of branches.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel OrdinalCombinatorics

/-- The conditions under which an internal property of branches agrees with a property `Φ`. -/
private def Agrees (Ψ : ZFSet.{0} → ZFSet.{0} → Prop)
    (Φ : (OmegaOne → OmegaOne → ℕ) → (OmegaOne → ℕ → Prop) → Prop) : Prop :=
  ∀ {e h : ZFSet.{0}} {i : OmegaOne → OmegaOne → ℕ} {k : OmegaOne → ℕ → Prop},
    IsIndexing (aleph1In U) e → (∀ a b, a < b → idx e (val b) (val a) = i b a) →
      (∀ a n, ZFSet.pair (val a) (zfNat n) ∈ h ↔ k a n) → (Ψ e h ↔ Φ i k)

section Codes

variable {Ψ : ZFSet.{0} → ZFSet.{0} → Prop}
  {Φ : (OmegaOne → OmegaOne → ℕ) → (OmegaOne → ℕ → Prop) → Prop}

private theorem forall_branch_iff' (hΦ : Agrees Ψ Φ) {e g : ZFSet.{0}}
    {i : OmegaOne → OmegaOne → ℕ} (he : IsIndexing (aleph1In U) e)
    (hi : ∀ a b, a < b → idx e (val b) (val a) = i b a) :
    (∀ s ∈ U, s ⊆ aleph1In U → ∀ r ∈ U, r ⊆ aleph1In U → ∀ h ∈ U,
      IsBranchSet (aleph1In U) g s r h → Ψ e h) ↔
      ∀ S R, Φ i (branchHits {p | nodeCode p.1 p.2.1 p.2.2.1 p.2.2.2 ∈ g} S R) := by
  constructor
  · intro H S R
    let P (z : ZFSet.{0}) : Prop := ∃ γ n, z = ZFSet.pair (val γ) (zfNat n) ∧
      branchHits {p | nodeCode p.1 p.2.1 p.2.2.1 p.2.2.2 ∈ g} S R γ n
    let h := ZFSet.sep P (ZFSet.prod (aleph1In U) ZFSet.omega)
    have hh (γ n) : ZFSet.pair (val γ) (zfNat n) ∈ h ↔
        branchHits {p | nodeCode p.1 p.2.1 p.2.2.1 p.2.2.2 ∈ g} S R γ n := by
      rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨-, γ', n', he, h1⟩
        obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp he
        obtain rfl := val_injective h2
        obtain rfl := zfNat_injective h3
        exact h1
      · exact fun h1 ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨(mem_aleph1 _).mpr ⟨γ, rfl⟩, zfNat_mem_omega n⟩,
          γ, n, rfl, h1⟩
    exact (hΦ he hi hh).mp (H _ (Set.mem_univ _) (code_subset S) _
      (Set.mem_univ _) (code_subset R) h (Set.mem_univ _) ((branch_iff rfl rfl).mpr hh))
  · intro H s _ hs r _ hr h _ hh
    obtain ⟨S, hs⟩ := exists_code hs
    obtain ⟨R, hr⟩ := exists_code hr
    exact (hΦ he hi ((branch_iff hs hr).mp hh)).mpr (H S R)

/-- The passage from sets of codes in the universe to subsets of `ω₁`, for a property of
branches. -/
private theorem exists_codes_univ_iff (hΦ : Agrees Ψ Φ) :
    (∃ e ∈ U, IsIndexing (aleph1In U) e ∧ ∃ g ∈ U, ∀ s ∈ U, s ⊆ aleph1In U → ∀ r ∈ U,
      r ⊆ aleph1In U → ∀ h ∈ U, IsBranchSet (aleph1In U) g s r h → Ψ e h) ↔
      ∃ i : OmegaOne → OmegaOne → ℕ, (∀ γ, Set.InjOn (i γ) (Set.Iio γ)) ∧
        ∃ g : Set (OmegaOne × Set OmegaOne × Set OmegaOne × ℕ), ∀ s r, Φ i (branchHits g s r) := by
  constructor
  · rintro ⟨e, -, he, g, -, h⟩
    refine ⟨fun b a ↦ idx e (val b) (val a), fun γ a ha b hb hab ↦ ?_, _,
      (forall_branch_iff' hΦ he fun _ _ _ ↦ rfl).mp h⟩
    exact val_injective (he.idx_injective ((mem_aleph1 _).mpr ⟨γ, rfl⟩) (val_mem_val.mpr ha)
      (val_mem_val.mpr hb) hab)
  · rintro ⟨i, hi, g, h⟩
    let E (z : ZFSet.{0}) : Prop :=
      ∃ b a, a < b ∧ z = ZFSet.pair (ZFSet.pair (val b) (val a)) (zfNat (i b a))
    let e := ZFSet.sep E (ZFSet.prod (ZFSet.prod (aleph1In U) (aleph1In U)) ZFSet.omega)
    have he {a b : OmegaOne} (hab : a < b) (n : ℕ) :
        ZFSet.pair (ZFSet.pair (val b) (val a)) (zfNat n) ∈ e ↔ n = i b a := by
      rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨-, b', a', -, h1⟩
        obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h1
        obtain ⟨h4, h5⟩ := ZFSet.pair_inj.mp h2
        obtain rfl := val_injective h4
        obtain rfl := val_injective h5
        exact zfNat_injective h3
      · rintro rfl
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨(mem_aleph1 _).mpr ⟨b, rfl⟩,
          (mem_aleph1 _).mpr ⟨a, rfl⟩⟩, zfNat_mem_omega _⟩, b, a, hab, rfl⟩
    have heI : IsIndexing (aleph1In U) e := by
      constructor
      · intro γ hγ η hη
        obtain ⟨b, rfl⟩ := (mem_aleph1 γ).mp hγ
        obtain ⟨a, hab, rfl⟩ := mem_val.mp hη
        refine ⟨_, zfNat_mem_omega (i b a), (he hab _).mpr rfl, fun m hm h1 ↦ ?_⟩
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
        rw [(he hab m).mp h1]
      · intro γ hγ η hη ζ hζ n hn h1 h2
        obtain ⟨b, rfl⟩ := (mem_aleph1 γ).mp hγ
        obtain ⟨a, hab, rfl⟩ := mem_val.mp hη
        obtain ⟨c, hcb, rfl⟩ := mem_val.mp hζ
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        rw [he hab] at h1
        rw [he hcb] at h2
        rw [hi b hab hcb (h1.symm.trans h2)]
    let G (z : ZFSet.{0}) : Prop := ∃ p ∈ g, z = nodeCode p.1 p.2.1 p.2.2.1 p.2.2.2
    let pO := powersetIn U (aleph1In U)
    let g' := ZFSet.sep G (ZFSet.prod (ZFSet.prod (aleph1In U) (ZFSet.prod pO pO)) ZFSet.omega)
    have hg : {p : OmegaOne × Set OmegaOne × Set OmegaOne × ℕ |
        nodeCode p.1 p.2.1 p.2.2.1 p.2.2.2 ∈ g'} = g := by
      ext p
      have hp (A : Set OmegaOne) : code A ∈ pO :=
        (mem_powersetIn (Set.mem_univ _)).mpr ⟨Set.mem_univ _, code_subset A⟩
      rw [Set.mem_ofPred_eq, ZFSet.mem_sep]
      constructor
      · rintro ⟨-, q, hq, h1⟩
        obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h1
        obtain ⟨h4, h5⟩ := ZFSet.pair_inj.mp h2
        obtain ⟨h6, h7⟩ := ZFSet.pair_inj.mp h5
        have : p = q := Prod.ext (val_injective h4) (Prod.ext (code_injective h6)
          (Prod.ext (code_injective h7) (zfNat_injective h3)))
        exact this ▸ hq
      · exact fun h1 ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨(mem_aleph1 _).mpr ⟨_, rfl⟩, ZFSet.pair_mem_prod.mpr ⟨hp _, hp _⟩⟩,
            zfNat_mem_omega _⟩, p, h1, rfl⟩
    refine ⟨e, Set.mem_univ _, heI, g', Set.mem_univ _, (forall_branch_iff' hΦ heI fun a b hab ↦
      (heI.pair_mem_iff ((mem_aleph1 _).mpr ⟨b, rfl⟩) (val_mem_val.mpr hab)).mp
        ((he hab _).mpr rfl)).mpr ?_⟩
    rwa [hg]

end Codes

/-! ### Sequences of traces -/

private theorem hits_val_iff {e h : ZFSet.{0}} {i : OmegaOne → OmegaOne → ℕ}
    {k : OmegaOne → ℕ → Prop} (hi : ∀ a b, a < b → idx e (val b) (val a) = i b a)
    (hk : ∀ a n, ZFSet.pair (val a) (zfNat n) ∈ h ↔ k a n) {W : Set OmegaOne} {γ : OmegaOne} :
    Hits (· ∈ ·) (idx e) (fun γ n ↦ ZFSet.pair γ (zfNat n) ∈ h) (val '' W) (val γ) ↔
      Hits (· < ·) i k W γ := by
  simp only [Hits, Set.exists_mem_image, Set.forall_mem_image, val_mem_val]
  refine exists_congr fun η ↦ and_congr_right fun _ ↦ and_congr_right fun hη ↦ ?_
  rw [hi _ _ hη, hk]
  exact and_congr_right fun _ ↦ forall₂_congr fun ζ _ ↦ forall_congr' fun hζ ↦ by rw [hi _ _ hζ]

private theorem isTraceBy_val_iff {e h : ZFSet.{0}} {i : OmegaOne → OmegaOne → ℕ}
    {k : OmegaOne → ℕ → Prop} (hi : ∀ a b, a < b → idx e (val b) (val a) = i b a)
    (hk : ∀ a n, ZFSet.pair (val a) (zfNat n) ∈ h ↔ k a n) {W : Set OmegaOne} :
    IsTraceBy (aleph1In U) e h (val '' W) ↔ IsTrace Set.univ (· < ·) i k W := by
  constructor
  · refine fun hW ↦ ⟨Set.subset_univ _, fun γ _ h1 ↦ val_injective.mem_set_image.mp ?_⟩
    exact hW.mem_of_hits _ ((mem_aleph1 _).mpr ⟨γ, rfl⟩) ((hits_val_iff hi hk).mpr h1)
  · refine fun hW ↦ ⟨?_, fun x hx h1 ↦ ?_⟩
    · rintro _ ⟨a, -, rfl⟩
      exact (mem_aleph1 _).mpr ⟨a, rfl⟩
    · obtain ⟨γ, rfl⟩ := (mem_aleph1 x).mp hx
      exact ⟨γ, hW.mem_of_hits γ (Set.mem_univ _) ((hits_val_iff hi hk).mp h1), rfl⟩

private theorem agrees_noVanishingTraces : Agrees (NoVanishingTracesIn U) NoVanishingTraces := by
  intro e h i k _ hi hk
  have hrow {w : ZFSet.{0}} {W : ℕ → Set OmegaOne}
      (hw : ∀ j a, ZFSet.pair (zfNat j) (val a) ∈ w ↔ a ∈ W j) (j : ℕ) :
      row (aleph1In U) w j = val '' W j := by
    ext x
    constructor
    · rintro ⟨h1, h2⟩
      obtain ⟨a, rfl⟩ := (mem_aleph1 x).mp h1
      exact ⟨a, (hw j a).mp h2, rfl⟩
    · rintro ⟨a, ha, rfl⟩
      exact ⟨(mem_aleph1 _).mpr ⟨a, rfl⟩, (hw j a).mpr ha⟩
  constructor
  · intro H W h1 h2
    let w := ZFSet.sep (fun z ↦ ∃ j a, z = ZFSet.pair (zfNat j) (val a) ∧ a ∈ W j)
      (ZFSet.prod ZFSet.omega (aleph1In U))
    have hw (j a) : ZFSet.pair (zfNat j) (val a) ∈ w ↔ a ∈ W j := by
      rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨-, j', a', he, ha⟩
        obtain ⟨h3, h4⟩ := ZFSet.pair_inj.mp he
        obtain rfl := zfNat_injective h3
        obtain rfl := val_injective h4
        exact ha
      · exact fun ha ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, (mem_aleph1 _).mpr ⟨a, rfl⟩⟩,
          j, a, rfl, ha⟩
    obtain ⟨γ, hγ, h3⟩ := H w (Set.mem_univ _) (fun j ↦ hrow hw j ▸ (h1 j).image val)
      fun j ↦ hrow hw j ▸ (isTraceBy_val_iff hi hk).mpr (h2 j)
    obtain ⟨γ, rfl⟩ := (mem_aleph1 γ).mp hγ
    simp only [hw] at h3
    exact ⟨γ, h3⟩
  · intro H w _ h1 h2
    have hw := hrow (w := w) (W := fun j ↦ {a | ZFSet.pair (zfNat j) (val a) ∈ w})
      fun _ _ ↦ Iff.rfl
    obtain ⟨γ, hγ⟩ := H _ (fun j ↦ Set.image_nonempty.mp (hw j ▸ h1 j))
      fun j ↦ (isTraceBy_val_iff hi hk).mp (hw j ▸ h2 j)
    exact ⟨_, (mem_aleph1 _).mpr ⟨γ, rfl⟩, hγ⟩

namespace SequenceFreeNodesIn

/-- In the universe the internal principle says that the space of some node system has no nontrivial
convergent sequence. -/
theorem univ_iff : SequenceFreeNodesIn (Set.univ : Set ZFSet.{0}) ↔ SequenceFreeNodes :=
  (exists_codes_univ_iff agrees_noVanishingTraces).trans sequenceFreeNodes_iff.symm

/-- If the principle holds in a countable transitive model of ZFC, then it is certified consistent
with ZFC. -/
theorem nonempty_consistentWithZFC (h : ∃ M : CTM.{0}, SequenceFreeNodesIn M.carrier) :
    Nonempty (ConsistentWithZFC SequenceFreeNodes) := by
  obtain ⟨φ, h1, h2⟩ := exists_sentence
  obtain ⟨M, hM⟩ := h
  exact ⟨⟨φ, h1, (h2 _).trans univ_iff, M, (h2 _).mpr hM⟩⟩

end SequenceFreeNodesIn

end TopologyByExample.IndependentSplitting
