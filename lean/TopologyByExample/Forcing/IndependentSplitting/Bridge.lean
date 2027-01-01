/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.Club
public import TopologyByExample.Forcing.Ambient.Order
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Theorems.IndependentSplitting.Branches
public import TopologyByExample.Forcing.IndependentSplitting.Internal

/-!
# The independent splitting principle in the universe

In the universe of all sets the internal form of the independent splitting principle is the
statement that some node system has the covering property at all points for all stationary sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel OrdinalCombinatorics

/-! ### Traces along an injection -/

section Map

variable {Ω Ω' : Type*} {φ : Ω → Ω'} {O' : Set Ω'} {r : Ω → Ω → Prop} {r' : Ω' → Ω' → Prop}
  {i : Ω → Ω → ℕ} {i' : Ω' → Ω' → ℕ} {h : Ω → ℕ → Prop} {h' : Ω' → ℕ → Prop}

/-- The covering relation is preserved by isomorphisms. -/
theorem covers_map (hφ : Function.Injective φ) (hO : ∀ x, x ∈ O' ↔ ∃ a, φ a = x)
    (hr : ∀ a b, r' (φ a) (φ b) ↔ r a b) (hi : ∀ a b, r a b → i' (φ b) (φ a) = i b a)
    (hh : ∀ a n, h' (φ a) n ↔ h a n) {F T : Set Ω} {β : Ω} :
    Covers O' r' i' h' (φ '' F) (φ '' T) (φ β) ↔ Covers Set.univ r i h F T β := by
  have hhit (W : Set Ω) (γ : Ω) : Hits r' i' h' (φ '' W) (φ γ) ↔ Hits r i h W γ := by
    constructor
    · rintro ⟨_, ⟨η, hη, rfl⟩, h1, h2, h3⟩
      have h1 := (hr _ _).mp h1
      rw [hi _ _ h1] at h2 h3
      refine ⟨η, hη, h1, (hh _ _).mp h2, fun ζ hζ hrζ ↦ ?_⟩
      rw [← hi _ _ hrζ]
      exact h3 _ ⟨ζ, hζ, rfl⟩ ((hr _ _).mpr hrζ)
    · rintro ⟨η, hη, h1, h2, h3⟩
      refine ⟨_, ⟨η, hη, rfl⟩, (hr _ _).mpr h1, ?_, ?_⟩
      · rw [hi _ _ h1]
        exact (hh _ _).mpr h2
      · rintro _ ⟨ζ, hζ, rfl⟩ hrζ
        have hrζ := (hr _ _).mp hrζ
        rw [hi _ _ h1, hi _ _ hrζ]
        exact h3 ζ hζ hrζ
  have hres (F W : Set Ω) (W' : Set Ω') (hW' : W' = φ '' W) :
      (∃ η ∈ φ '' F, η ∈ W') ↔ ∃ η ∈ F, η ∈ W := by
    subst hW'
    constructor
    · rintro ⟨_, ⟨η, hη, rfl⟩, h1⟩
      exact ⟨η, hη, hφ.mem_set_image.mp h1⟩
    · rintro ⟨η, hη, h1⟩
      exact ⟨_, ⟨η, hη, rfl⟩, ⟨η, h1, rfl⟩⟩
  have hhits (T W : Set Ω) : (∃ γ ∈ φ '' T, Hits r' i' h' (φ '' W) γ) ↔
      ∃ γ ∈ T, Hits r i h W γ := by
    constructor
    · rintro ⟨_, ⟨γ, hγ, rfl⟩, h1⟩
      exact ⟨γ, hγ, (hhit W γ).mp h1⟩
    · rintro ⟨γ, hγ, h1⟩
      exact ⟨_, ⟨γ, hγ, rfl⟩, (hhit W γ).mpr h1⟩
  have htr (W : Set Ω) : IsTrace O' r' i' h' (φ '' W) ↔ IsTrace Set.univ r i h W := by
    refine ⟨fun hW ↦ ⟨Set.subset_univ _, fun γ _ h1 ↦ ?_⟩, fun hW ↦ ⟨?_, fun x hx h1 ↦ ?_⟩⟩
    · exact hφ.mem_set_image.mp (hW.mem_of_hits _ ((hO _).mpr ⟨γ, rfl⟩) ((hhit W γ).mpr h1))
    · rintro _ ⟨a, -, rfl⟩
      exact (hO _).mpr ⟨a, rfl⟩
    · obtain ⟨γ, rfl⟩ := (hO x).mp hx
      exact ⟨γ, hW.mem_of_hits γ (Set.mem_univ _) ((hhit W γ).mp h1), rfl⟩
  constructor
  · intro hc W hW hβ
    have h1 := hc (φ '' W) ((htr W).mpr hW) ⟨β, hβ, rfl⟩
    rwa [hres F W _ rfl, hhits] at h1
  · intro hc W' hW' hβ
    have h1 : W' = φ '' (φ ⁻¹' W') := by
      refine (Set.image_preimage_eq_of_subset fun x hx ↦ ?_).symm
      obtain ⟨a, rfl⟩ := (hO x).mp (hW'.subset hx)
      exact ⟨a, rfl⟩
    rw [h1] at hW' ⊢
    rw [hres F _ _ rfl, hhits]
    exact hc _ ((htr _).mp hW') hβ

end Map

/-! ### Codes -/

/-- The universe as a transitive model. -/
abbrev U : Set ZFSet.{0} := Set.univ

/-- The ordinal of the universe with the number `a`. -/
@[expose] noncomputable def val (a : OmegaOne) : ZFSet.{0} := (toZFSetOrderIso omegaOneOrd a).val

/-- The set of ordinals which corresponds to the set `A` of countable ordinals. -/
@[expose] noncomputable def code (A : Set OmegaOne) : ZFSet.{0} :=
  (setEquivSubset omegaOneOrd A).val

theorem mem_aleph1 (x : ZFSet.{0}) : x ∈ aleph1In U ↔ ∃ a, val a = x := by
  rw [aleph1In_univ_eq_omegaOneOrd]
  refine ⟨fun hx ↦ exists_toZFSetOrderIso_eq hx, ?_⟩
  rintro ⟨a, rfl⟩
  exact (toZFSetOrderIso _ a).property

theorem val_mem_val {a b : OmegaOne} : val a ∈ val b ↔ a < b := toZFSetOrderIso_mem_iff

theorem val_injective : Function.Injective val := fun _ _ h ↦ toZFSetOrderIso_injective h

theorem mem_val {x : ZFSet.{0}} {a : OmegaOne} : x ∈ val a ↔ ∃ b < a, val b = x :=
  mem_toZFSetOrderIso_iff

private theorem mem_code {A : Set OmegaOne} {x : ZFSet.{0}} : x ∈ code A ↔ ∃ a ∈ A, val a = x :=
  mem_setEquivSubset

private theorem val_mem_code {A : Set OmegaOne} {a : OmegaOne} : val a ∈ code A ↔ a ∈ A :=
  toZFSetOrderIso_mem_setEquivSubset_iff

theorem code_injective : Function.Injective code := fun _ _ h ↦
  (setEquivSubset omegaOneOrd).injective (Subtype.ext h)

theorem code_subset (A : Set OmegaOne) : code A ⊆ aleph1In U := fun _ hx ↦
  let ⟨a, _, h⟩ := mem_code.mp hx
  (mem_aleph1 _).mpr ⟨a, h⟩

theorem exists_code_eq {S : ZFSet.{0}} (hS : S ⊆ aleph1In U) : ∃ A, code A = S := by
  refine ⟨{a | val a ∈ S}, ZFSet.ext fun x ↦ mem_code.trans ⟨?_, fun hx ↦ ?_⟩⟩
  · rintro ⟨a, ha, rfl⟩
    exact ha
  · obtain ⟨a, rfl⟩ := (mem_aleph1 x).mp (hS hx)
    exact ⟨a, hx, rfl⟩

private theorem code_inter_val (A : Set OmegaOne) (γ : OmegaOne) :
    code A ∩ val γ = code (A ∩ Set.Iio γ) := by
  ext x
  rw [ZFSet.mem_inter, mem_code, mem_code]
  constructor
  · rintro ⟨⟨a, ha, rfl⟩, h⟩
    exact ⟨a, ⟨ha, val_mem_val.mp h⟩, rfl⟩
  · rintro ⟨a, ⟨ha, h⟩, rfl⟩
    exact ⟨⟨a, ha, rfl⟩, val_mem_val.mpr h⟩

private theorem image_val (A : Set OmegaOne) : val '' A = {x | x ∈ code A} :=
  Set.ext fun _ ↦ mem_code.symm

private theorem code_mem_fin (F : Finset OmegaOne) :
    code F ∈ finSubsetsIn U (aleph1In U) := by
  refine (mem_finSubsetsIn (Set.mem_univ _)).mpr ⟨Set.mem_univ _, code_subset _,
    isFiniteIn_of_finite (Set.mem_univ _) ?_⟩
  rw [← image_val]
  exact F.finite_toSet.image _

private theorem exists_finset {F : ZFSet.{0}} (hF : F ∈ finSubsetsIn U (aleph1In U)) :
    ∃ F' : Finset OmegaOne, code F' = F := by
  obtain ⟨A, rfl⟩ := exists_code_eq ((mem_finSubsetsIn (Set.mem_univ _)).mp hF).2.1
  have hA : A.Finite := by
    have := finite_of_mem_finSubsetsIn (Set.mem_univ _) hF
    rw [← image_val] at this
    exact this.of_finite_image val_injective.injOn
  exact ⟨hA.toFinset, by rw [hA.coe_toFinset]⟩

/-- The internal covering property in the universe. -/
private theorem stationaryCoveringIn_iff {e h : ZFSet.{0}} {i : OmegaOne → OmegaOne → ℕ}
    {k : OmegaOne → ℕ → Prop} (hi : ∀ a b, a < b → idx e (val b) (val a) = i b a)
    (hk : ∀ a n, ZFSet.pair (val a) (zfNat n) ∈ h ↔ k a n) :
    StationaryCoveringIn U e h ↔ StationaryCovering i k := by
  have hc (F T : Finset OmegaOne) (β : OmegaOne) :
      CoversBy (aleph1In U) e h (code F) (code T) (val β) ↔
        Covers Set.univ (· < ·) i k F T β := by
    rw [CoversBy, ← image_val, ← image_val]
    exact covers_map (r := (· < ·)) (r' := (· ∈ ·)) val_injective mem_aleph1
      (fun _ _ ↦ val_mem_val) hi hk
  constructor
  · intro H S hS
    obtain ⟨F, hF, h1⟩ := H (code S) (Set.mem_univ _) (isStationaryIn_univ_iff.mpr hS)
    obtain ⟨F, rfl⟩ := exists_finset hF
    refine ⟨F, fun β ↦ ?_⟩
    obtain ⟨T, hT, hTS, h2⟩ := h1 _ ((mem_aleph1 _).mpr ⟨β, rfl⟩)
    obtain ⟨T, rfl⟩ := exists_finset hT
    exact ⟨T, fun a ha ↦ val_mem_code.mp (hTS (val_mem_code.mpr ha)), (hc F T β).mp h2⟩
  · intro H S _ hS
    obtain ⟨S, rfl⟩ := exists_code_eq hS.1
    obtain ⟨F, h1⟩ := H S (isStationaryIn_univ_iff.mp hS)
    refine ⟨_, code_mem_fin F, fun β hβ ↦ ?_⟩
    obtain ⟨β, rfl⟩ := (mem_aleph1 β).mp hβ
    obtain ⟨T, hTS, h2⟩ := h1 β
    refine ⟨_, code_mem_fin T, fun x hx ↦ ?_, (hc F T β).mpr h2⟩
    obtain ⟨a, ha, rfl⟩ := mem_code.mp hx
    exact val_mem_code.mpr (hTS ha)

/-- The code of the node with level `γ`, sets `A` and `B`, and number `n`. -/
@[expose] noncomputable def nodeCode (γ : OmegaOne) (A B : Set OmegaOne) (n : ℕ) : ZFSet.{0} :=
  ZFSet.pair (ZFSet.pair (val γ) (ZFSet.pair (code A) (code B))) (zfNat n)

theorem branch_iff {g s r h : ZFSet.{0}} {S R : Set OmegaOne} (hs : code S = s)
    (hr : code R = r) : IsBranchSet (aleph1In U) g s r h ↔ ∀ γ n,
      ZFSet.pair (val γ) (zfNat n) ∈ h ↔
        branchHits {p | nodeCode p.1 p.2.1 p.2.2.1 p.2.2.2 ∈ g} S R γ n := by
  subst hs hr
  have key (γ n) : (ZFSet.pair (val γ) (zfNat n) ∈ h ↔ branchHits
      {p | nodeCode p.1 p.2.1 p.2.2.1 p.2.2.2 ∈ g} S R γ n) ↔ (ZFSet.pair (val γ) (zfNat n) ∈ h ↔
        ¬(ZFSet.pair (ZFSet.pair (val γ) (ZFSet.pair (code S ∩ val γ) (code R ∩ val γ)))
          (zfNat n) ∈ g ↔ val γ ∈ code S)) := by
    rw [code_inter_val, code_inter_val, val_mem_code]
    exact Iff.rfl
  constructor
  · exact fun H γ n ↦ (key γ n).mpr (H _ ((mem_aleph1 _).mpr ⟨γ, rfl⟩) _ (zfNat_mem_omega n))
  · intro H γ hγ n hn
    obtain ⟨γ, rfl⟩ := (mem_aleph1 γ).mp hγ
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact (key γ n).mp (H γ n)

/-- For a set `g` of codes, all branches have the covering property in the universe if and only if
this holds for the subsets of `ω₁`. -/
private theorem forall_branch_iff {e g : ZFSet.{0}} {i : OmegaOne → OmegaOne → ℕ}
    (hi : ∀ a b, a < b → idx e (val b) (val a) = i b a) :
    (∀ s ∈ U, s ⊆ aleph1In U → ∀ r ∈ U, r ⊆ aleph1In U → ∀ h ∈ U,
      IsBranchSet (aleph1In U) g s r h → StationaryCoveringIn U e h) ↔
      ∀ S R, StationaryCovering i
        (branchHits {p | nodeCode p.1 p.2.1 p.2.2.1 p.2.2.2 ∈ g} S R) := by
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
    exact (stationaryCoveringIn_iff hi hh).mp (H _ (Set.mem_univ _) (code_subset S) _
      (Set.mem_univ _) (code_subset R) h (Set.mem_univ _) ((branch_iff rfl rfl).mpr hh))
  · intro H s _ hs r _ hr h _ hh
    obtain ⟨S, hs⟩ := exists_code_eq hs
    obtain ⟨R, hr⟩ := exists_code_eq hr
    exact (stationaryCoveringIn_iff hi ((branch_iff hs hr).mp hh)).mpr (H S R)

/-- In the universe the internal principle is the principle about node systems. -/
theorem independentSplittingIn_univ : IndependentSplittingIn (Set.univ : Set ZFSet.{0}) ↔
    ∃ N : NodeSystem, ∀ x : N.Space, ∀ S, IsStationary S → NodeSystem.CoversAt x S := by
  rw [exists_nodeSystem_iff]
  constructor
  · rintro ⟨e, -, he, g, -, h⟩
    refine ⟨fun b a ↦ idx e (val b) (val a), fun γ a ha b hb hab ↦ ?_, _,
      (forall_branch_iff fun _ _ _ ↦ rfl).mp h⟩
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
    refine ⟨e, Set.mem_univ _, heI, g', Set.mem_univ _, (forall_branch_iff fun a b hab ↦
      (heI.pair_mem_iff ((mem_aleph1 _).mpr ⟨b, rfl⟩) (val_mem_val.mpr hab)).mp
        ((he hab _).mpr rfl)).mpr ?_⟩
    rwa [hg]

end TopologyByExample.IndependentSplitting
