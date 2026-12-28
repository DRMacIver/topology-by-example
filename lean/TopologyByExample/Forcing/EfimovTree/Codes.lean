/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.EfimovTree.Nodes
public import TopologyByExample.Forcing.EfimovTree.Reflect
public import TopologyByExample.Forcing.IndependentSplitting.LastModel
import TopologyByExample.Forcing.CohenSymmetry.Bounds

/-!
# Families of nodes

A family consists of nodes `(s, a)` and places `D` which are indexed by a stationary set of
countable ordinals `u`. The place `e` is a drop of the member `u` from an earlier member `w` if the
branches separate at `e`, or if `e` is the place which is assigned to `w` and the branches agree
below `w`.

* `IsFamily`, `Drops`, `Avoids`, `Splits`;
* `exists_code`: under the continuum hypothesis the nodes have countable ordinals as codes;
* `exists_threshold`: the least stage at which stationarily many members of the family appear.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovTree

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {T : Set ZFSet.{u}} [TransitiveModel T]
  {O I d c g α β γ δ κ lam a b s s' t t' D D' e i n u' w x φ C ρ : ZFSet.{u}}

/-! ### Families -/

/-- The place `e` is a drop of the branch `s` with index `x` from the branch `s'` with index `w` and
place `D'`. Only places below `δ` are considered. -/
def Drops (δ w s' D' x s e : ZFSet.{u}) : Prop :=
  e ∈ x ∧ e ∈ δ ∧ ((e ∈ w ∧ (e ∈ s ↔ e ∉ s') ∧ ∀ z ∈ e, z ∈ s ↔ z ∈ s') ∨
    (e = D' ∧ (∀ z ∈ w, z ∈ D') ∧ ∀ z ∈ w, z ∈ s ↔ z ∈ s'))

/-- The node `(s, a)` with the place `D` is the member of `φ` with index `x`. -/
def Member (φ x s a D : ZFSet.{u}) : Prop :=
  ZFSet.pair x (ZFSet.pair s (ZFSet.pair a D)) ∈ φ

/-- A family of nodes. The nodes have length at least `x ∩ δ`, and if `δ` is countable then the
lengths are bounded by `γ`. -/
structure IsFamily (T : Set ZFSet.{u}) [TransitiveModel T] (δ γ φ : ZFSet.{u}) : Prop where
  mem : φ ∈ T
  unique : ∀ x p q, ZFSet.pair x p ∈ φ → ZFSet.pair x q ∈ φ → p = q
  form : ∀ x p, ZFSet.pair x p ∈ φ → x ∈ aleph1In T ∧ ∃ s ∈ T, ∃ a ∈ aleph1In T, ∃ D ∈ aleph1In T,
    p = ZFSet.pair s (ZFSet.pair a D) ∧ s ⊆ a ∧ (∀ e ∈ x, e ∈ δ → e ∈ a) ∧
      (δ = aleph1In T ∨ a ⊆ γ)
  bound : δ ∈ insert (aleph1In T) (aleph1In T)
  bound' : γ ∈ aleph1In T

theorem IsFamily.member (h : IsFamily T δ γ φ) (hm : Member φ x s a D) :
    x ∈ aleph1In T ∧ s ∈ T ∧ a ∈ aleph1In T ∧ D ∈ aleph1In T ∧ s ⊆ a ∧
      (∀ e ∈ x, e ∈ δ → e ∈ a) ∧ (δ = aleph1In T ∨ a ⊆ γ) := by
  obtain ⟨hx, s', hs, a', ha, D', hD, he, h₁, h₂, h₃⟩ := h.form _ _ hm
  obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  exact ⟨hx, hs, ha, hD, h₁, h₂, h₃⟩

theorem IsFamily.member_unique (h : IsFamily T δ γ φ) (hm : Member φ x s a D)
    (hm' : Member φ x s' b D') : s = s' ∧ a = b ∧ D = D' := by
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp (h.unique _ _ _ hm hm')
  exact ⟨h₁, ZFSet.pair_inj.mp h₂⟩

theorem IsFamily.exists_member (h : IsFamily T δ γ φ) (hx : x ∈ dom φ) :
    ∃ s a D, Member φ x s a D := by
  obtain ⟨p, hp⟩ := mem_dom.mp hx
  obtain ⟨-, s, -, a, -, D, -, rfl, -⟩ := h.form _ _ hp
  exact ⟨s, a, D, hp⟩

theorem mem_dom_of_member (hm : Member φ x s a D) : x ∈ dom φ := mem_dom.mpr ⟨_, hm⟩

/-- The node `(s, a)` avoids one side at the place `e`, if the level is at least `n`. -/
def Avoids (M : CTM.{u}) (I d c g s a n i e : ZFSet.{u}) : Prop :=
  ∀ C, Along M (aleph1In M.carrier) I d c g s C → ∀ m ∈ ZFSet.omega.{u}, LevelAt I C s a e m →
    (∀ z ∈ n, z ∈ m) → ¬(ZFSet.pair a e ∈ C ↔ ∅ ∈ i)

/-- The node `(s, b)` splits the set of places with property `K`. -/
def Splits (M : CTM.{u}) (I d c g s b : ZFSet.{u}) (K : ZFSet.{u} → Prop) : Prop :=
  ∀ C, Along M (aleph1In M.carrier) I d c g s C →
    (∀ k ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, k ∈ n ∧ ∃ e, K e ∧ LevelAt I C s b e n) →
      ∀ (P : Prop), ∀ k ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, k ∈ n ∧ ∃ e, K e ∧
        LevelAt I C s b e n ∧ (ZFSet.pair b e ∈ C ↔ P)

/-! ### Codes for nodes -/

/-- Under the continuum hypothesis the nodes with a place have countable ordinals as codes. -/
theorem exists_code (hCH : CHIn T) : ∃ e ∈ T, (∀ s ∈ T, ∀ a ∈ aleph1In T, ∀ D ∈ aleph1In T, s ⊆ a →
      ∃ t ∈ aleph1In T, ZFSet.pair (ZFSet.pair s (ZFSet.pair a D)) t ∈ e) ∧
    ∀ p q t, ZFSet.pair p t ∈ e → ZFSet.pair q t ∈ e → p = q := by
  have hO := aleph1In_mem (M := T)
  have hP := cntSubsetsIn_mem hO
  have h₁ := CohenSymmetry.smallIn_countable_subsets (M := T) (hasInjectionIn_refl hO) hO hCH
  have hOO := prod_mem hO hO
  obtain ⟨e, he, hef, hei⟩ : HasInjectionIn T
      (ZFSet.prod (cntSubsetsIn T (aleph1In T)) (ZFSet.prod (aleph1In T) (aleph1In T)))
        (aleph1In T) :=
    hasInjectionIn_prod_of_bounds hO isCardinalIn_aleph1In omega_subset_aleph1In hP hOO h₁
      hasInjectionIn_square
  refine ⟨e, he, fun s hs a ha D hD hsa ↦ ?_, fun p q t h h' ↦
    hei _ (ZFSet.pair_mem_prod.mp (hef.1 h)).1 _ (ZFSet.pair_mem_prod.mp (hef.1 h')).1 _
      (ZFSet.pair_mem_prod.mp (hef.1 h)).2 h h'⟩
  have hp : ZFSet.pair s (ZFSet.pair a D) ∈ ZFSet.prod (cntSubsetsIn T (aleph1In T))
      (ZFSet.prod (aleph1In T) (aleph1In T)) :=
    ZFSet.pair_mem_prod.mpr ⟨(mem_cntSubsetsIn hO).mpr ⟨hs, fun z hz ↦
      mem_aleph1_trans (hsa hz) ha, isCountableIn_of_subset hs (trans hO ha) hsa
        (isCountableIn_of_mem_aleph1In ha)⟩, ZFSet.pair_mem_prod.mpr ⟨ha, hD⟩⟩
  exact ⟨_, apply_mem_codomain hef hp, pair_apply_mem (isFunction_of_isFunc hef)
    ((dom_eq_of_isFunc hef).symm ▸ hp)⟩

/-! ### Stages -/

variable (hG : IsGeneric (B.poset B.index_top) G)

/-- A set of pairs of countable ordinals of the last model belongs to an earlier stage. -/
theorem exists_stage_rel (hα : α ∈ aleph2In M.carrier) (hx : x ∈ St hG B.index_top)
    (hxs : x ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
    ∃ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier), α ⊆ β ∧ x ∈ St hG (B.index_lt hβ) := by
  have hN := ground_subset hG B.index_top
  have hO := aleph1In_mem (M := M.carrier)
  obtain ⟨j, hj, hjf, hji⟩ := hasInjectionIn_square (N := M.carrier)
  have hjN := hN hj
  have hON := hN hO
  let y := ZFSet.sep (fun t ↦ ∃ z ∈ x, ZFSet.pair z t ∈ j) (aleph1In M.carrier)
  have hy : y ∈ St hG B.index_top := sep_mem_of_definable (by tvdef) hON
  have h0 := empty_mem (St hG B.index_top)
  have hs0 : (∅ : ZFSet.{u}) ⊆ aleph1In M.carrier := fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  obtain ⟨β, hβ, -, h, -, -⟩ := exists_limit_stage_mem hG hy h0 h0 ZFSet.sep_subset hs0 hs0
  have hαo := isOrdinal_aleph2In.mem hα
  have hβo := isOrdinal_aleph2In.mem hβ
  obtain ⟨ζ, hζ, h₁, h₂⟩ : ∃ ζ ∈ aleph2In M.carrier, α ⊆ ζ ∧ β ⊆ ζ := by
    rcases hαo.mem_trichotomous hβo with h | h | h
    · exact ⟨β, hβ, hβo.isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨β, hβ, h ▸ fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨α, hα, fun _ h ↦ h, hαo.isTransitive _ h⟩
  have hi := B.index_lt hζ
  refine ⟨ζ, hζ, h₁, ?_⟩
  have hy' := st_mono hG hi (B.index_lt hβ) h₂ h
  have hN' := ground_subset hG hi
  have hj' := hN' hj
  have he : x = ZFSet.sep (fun z ↦ ∃ t ∈ y, ZFSet.pair z t ∈ j)
      (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) := by
    ext z
    refine ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · have hp := pair_apply_mem (isFunction_of_isFunc hjf)
        ((dom_eq_of_isFunc hjf).symm ▸ hxs hz)
      exact ZFSet.mem_sep.mpr ⟨hxs hz, _, ZFSet.mem_sep.mpr
        ⟨apply_mem_codomain hjf (hxs hz), z, hz, hp⟩, hp⟩
    · obtain ⟨hz, t, ht, hzt⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨-, z', hz', h'⟩ := ZFSet.mem_sep.mp ht
      exact hji _ hz _ (hxs hz') _ (ZFSet.pair_mem_prod.mp (hjf.1 hzt)).2 hzt h' ▸ hz'
  rw [he]
  exact sep_mem_of_definable (by tvdef) (prod_mem (hN' hO) (hN' hO))

/-- The level of a set in the last model. -/
abbrev HasLevel (_ : IsGeneric (B.poset B.index_top) G) (ρ s : ZFSet.{u}) : Prop :=
  IndependentSplitting.IsLevel M (gs (G := G) B.index_top) ρ s ∅

theorem empty_subset_aleph1 : (∅ : ZFSet.{u}) ⊆ aleph1In M.carrier :=
  fun _ h ↦ (ZFSet.notMem_empty _ h).elim

theorem HasLevel.mem (hs : s ⊆ aleph1In M.carrier) (hρ : B.Index ρ) (h : HasLevel hG ρ s) :
    IsLim ρ ∧ s ∈ St hG hρ :=
  let h := (isLevel_iff hG B.index_top hρ (B.index_subset hρ) hs empty_subset_aleph1).mp h
  ⟨h.1, h.2.1⟩

theorem HasLevel.unique {ρ' : ZFSet.{u}} (hρ : B.Index ρ) (hρ' : B.Index ρ')
    (h : HasLevel hG ρ s) (h' : HasLevel hG ρ' s) : ρ = ρ' :=
  IndependentSplitting.IsLevel.unique hρ hρ' h h'

/-- The parts of a set of level `ρ` have levels up to `ρ`. -/
theorem exists_hasLevel (hs : s ⊆ aleph1In M.carrier) (hρ : B.Index ρ) (hl : IsLim ρ)
    (h : s ∈ St hG hρ) : ∃ ρ', B.Index ρ' ∧ (ρ' ∈ ρ ∨ ρ' = ρ) ∧ HasLevel hG ρ' s :=
  exists_isLevel hG hρ hl hs empty_subset_aleph1 h (empty_mem _)

/-- Each countable set of the last model has a level. -/
theorem exists_hasLevel_top (hs : s ∈ St hG B.index_top) (hsO : s ⊆ aleph1In M.carrier) :
    ∃ ρ ∈ aleph2In M.carrier, HasLevel hG ρ s := by
  obtain ⟨β, hβ, hl, h, -, -⟩ := exists_limit_stage_mem hG hs (empty_mem _) (empty_mem _) hsO
    empty_subset_aleph1 empty_subset_aleph1
  obtain ⟨ρ, -, h₁, h₂⟩ := exists_hasLevel hG hsO (B.index_lt hβ) hl h
  exact ⟨ρ, h₁.elim (isOrdinal_aleph2In.isTransitive _ hβ ·) (· ▸ hβ), h₂⟩

/-- The sides along a branch do not depend on the stage in which they are computed. -/
theorem along_congr (hα : B.Index α) (hs : s ⊆ aleph1In M.carrier) (hρ : ρ ∈ α)
    (h : HasLevel hG ρ s) : Along M O I d c (gs (G := G) hα) s C ↔
      Along M O I d c (gs (G := G) B.index_top) s C := by
  have hρ' := B.index_of_mem hα hρ
  obtain ⟨hl, hsρ⟩ := h.mem hG hs hρ'
  suffices realSet M d c (gs (G := G) hα) s = realSet M d c (gs (G := G) B.index_top) s by
    rw [Along, Along, this]
  ext z
  refine ZFSet.mem_pairSep.trans (Iff.trans ?_ ZFSet.mem_pairSep.symm)
  refine exists_congr fun b ↦ and_congr_right fun hb ↦ exists_congr fun n ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  have hbs : s ∩ b ⊆ aleph1In M.carrier := inter_sub hs
  obtain ⟨a, ha', h₁, h₂⟩ := exists_hasLevel hG hbs hρ' hl
    (inter_mem hsρ (ground_subset hG hρ' (trans aleph1In_mem hb)))
  have ha : a ∈ α := h₁.elim ((B.index_ordinal hα).isTransitive _ hρ ·) (· ▸ hρ)
  rw [empty_inter]
  rw [dataAt_iff hG hα ha ((isLevel_congr hG hα ha' (B.subset_of_mem hα ha) hbs
    empty_subset_aleph1).mpr h₂), dataAt_iff hG B.index_top (B.index_subset hα ha) h₂]

/-! ### The least stage of a family -/

/-- The indices of the members with levels below `β`. -/
noncomputable def early (hG : IsGeneric (B.poset B.index_top) G) (φ β : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ s ∈ powersetIn (St hG B.index_top) (aleph1In M.carrier),
    ∃ a ∈ aleph1In M.carrier, ∃ D ∈ aleph1In M.carrier, Member φ x s a D ∧
      ∃ ρ ∈ β, HasLevel hG ρ s) (dom φ)

theorem definable_hasLevel : Definable2 (St hG B.index_top) (HasLevel hG) := by
  have h₁ := definable_lives (ground_subset hG B.index_top) (gs_mem hG B.index_top)
  have h₂ := definable_isLim (N := St hG B.index_top)
  have h₃ := empty_mem (St hG B.index_top)
  unfold HasLevel IndependentSplitting.IsLevel
  generalize gs (G := G) B.index_top = g at *
  tvdef [h₁, h₂]

theorem early_mem (hφ : φ ∈ St hG B.index_top) (hβ : β ∈ St hG B.index_top) :
    early hG φ β ∈ St hG B.index_top := by
  have h₁ := definable_hasLevel hG
  have h₂ := ground_subset hG B.index_top (aleph1In_mem (M := M.carrier))
  have h₃ := powersetIn_mem h₂
  refine sep_mem_of_definable ?_ (dom_mem hφ)
  unfold Member
  generalize powersetIn (St hG B.index_top) (aleph1In M.carrier) = P, aleph1In M.carrier = O at *
  tvdef [h₁]

theorem mem_early (hφ : IsFamily (St hG B.index_top) δ γ φ) (hm : Member φ x s a D) :
    x ∈ early hG φ β ↔ ∃ ρ ∈ β, HasLevel hG ρ s := by
  have hO := aleph1_st hG B.index_top
  constructor
  · intro h
    obtain ⟨-, s', -, a', -, D', -, h₁, h₂⟩ := ZFSet.mem_sep.mp h
    exact (hφ.member_unique hm h₁).1 ▸ h₂
  · intro h
    obtain ⟨-, hs, ha, hD, hsa, -⟩ := hφ.member hm
    exact ZFSet.mem_sep.mpr ⟨mem_dom_of_member hm, s, (mem_powersetIn (ground_subset hG _
      aleph1In_mem)).mpr ⟨hs, fun z hz ↦ hO ▸ mem_aleph1_trans (hsa hz) ha⟩, a, hO ▸ ha, D,
        hO ▸ hD, hm, h⟩

/-- A stationary set stays stationary without a set which is not stationary. -/
theorem isStationaryIn_diff {A A' : ZFSet.{u}} (hA : IsStationaryIn T A)
    (hA' : A' ⊆ aleph1In T) (h : ¬ IsStationaryIn T A') :
    IsStationaryIn T (ZFSet.sep (· ∉ A') A) := by
  have : ∃ C ∈ T, IsClubIn T C ∧ ∀ α ∈ A', α ∉ C := by
    by_contra! hno
    exact h ⟨hA', hno⟩
  obtain ⟨C, hC, hCc, hd⟩ := this
  refine (hA.inter_club hC hCc).mono (fun x hx ↦ ?_) fun x hx ↦ hA.1 (ZFSet.mem_sep.mp hx).1
  obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp hx
  exact ZFSet.mem_sep.mpr ⟨h₁, fun h ↦ hd x h h₂⟩

/-- The least stage of a family: on a stationary set either all levels are equal, or they are
cofinal in a limit. -/
theorem exists_threshold (hφ : IsFamily (St hG B.index_top) δ γ φ)
    (hs : IsStationaryIn (St hG B.index_top) (dom φ)) :
    ∃ A ∈ St hG B.index_top, A ⊆ dom φ ∧ IsStationaryIn (St hG B.index_top) A ∧
      ∃ κ ∈ aleph2In M.carrier, IsLim κ ∧
        ((∀ x ∈ A, ∀ s a D, Member φ x s a D → HasLevel hG κ s) ∨
          (∀ x ∈ A, ∀ s a D, Member φ x s a D → ∃ ρ ∈ κ, HasLevel hG ρ s) ∧
            ∀ β ∈ κ, ∃ x ∈ A, ∃ s a D, Member φ x s a D ∧ ∃ ρ ∈ κ, HasLevel hG ρ s ∧ β ⊆ ρ) := by
  classical
  have hO := aleph1_st hG B.index_top
  have hON := ground_subset hG B.index_top (aleph1In_mem (M := M.carrier))
  have hsO {x s a D : ZFSet.{u}} (hm : Member φ x s a D) : s ⊆ aleph1In M.carrier := fun z hz ↦
    let h := hφ.member hm
    hO ▸ mem_aleph1_trans (h.2.2.2.2.1 hz) h.2.2.1
  have ho2 := isOrdinal_aleph2In (M := M.carrier)
  have hsub {β : ZFSet.{u}} : early hG φ β ⊆ dom φ := ZFSet.sep_subset
  have hex : ∃ β ∈ aleph2In M.carrier, IsStationaryIn (St hG B.index_top) (early hG φ β) := by
    let X := ZFSet.sep (fun s ↦ ∃ x ∈ dom φ, ∃ a ∈ aleph1In M.carrier, ∃ D ∈ aleph1In M.carrier,
      Member φ x s a D) (powersetIn (St hG B.index_top) (aleph1In M.carrier))
    have hP := powersetIn_mem hON
    have hd := dom_mem hφ.mem
    have hφ' := hφ.mem
    have hX : X ∈ St hG B.index_top := by
      refine sep_mem_of_definable ?_ hP
      unfold Member
      generalize aleph1In M.carrier = O, dom φ = E at *
      tvdef
    have hXi : HasInjectionIn (St hG B.index_top) X (aleph1In (St hG B.index_top)) := by
      obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := St hG B.index_top) (I := X)
        (B := aleph1In M.carrier) (P := fun s x ↦ ∃ a ∈ aleph1In M.carrier,
          ∃ D ∈ aleph1In M.carrier, Member φ x s a D) hX hON (by
            unfold Member
            generalize aleph1In M.carrier = O at *
            tvdef) fun s hs' ↦ by
          obtain ⟨-, x, hx, h⟩ := ZFSet.mem_sep.mp hs'
          exact ⟨x, hO ▸ hs.1 hx, h⟩
      refine ⟨f, hf, hO.symm ▸ hff, fun s hs' s' hs'' x _ h h' ↦ ?_⟩
      have hfn := isFunction_of_isFunc hff
      obtain ⟨a, -, D, -, h₁⟩ := hfs s hs'
      obtain ⟨a', -, D', -, h₂⟩ := hfs s' hs''
      rw [apply_eq_of_mem hfn h] at h₁
      rw [apply_eq_of_mem hfn h'] at h₂
      exact (hφ.member_unique h₁ h₂).1
    obtain ⟨β, hβ, hl, h⟩ := exists_limit_stage_subset hG hX (fun s hs' ↦
      ((mem_powersetIn hON).mp (ZFSet.mem_sep.mp hs').1).2) hXi
    refine ⟨insert β β, succ_mem_aleph2In hβ, hs.mono (fun x hx ↦ ?_) (hsub.trans hs.1)⟩
    obtain ⟨s, a, D, hm⟩ := hφ.exists_member hx
    obtain ⟨-, hsT, ha, hD, -⟩ := hφ.member hm
    obtain ⟨ρ, -, h₁, h₂⟩ := exists_hasLevel hG (hsO hm) (B.index_lt hβ) hl (h s
      (ZFSet.mem_sep.mpr ⟨(mem_powersetIn hON).mpr ⟨hsT, hsO hm⟩, x, hx, a, hO ▸ ha, D, hO ▸ hD,
        hm⟩))
    exact (mem_early hG hφ hm).mpr ⟨ρ, ZFSet.mem_insert_iff.mpr h₁.symm, h₂⟩
  obtain ⟨lam, ⟨hlam, hst⟩, hmin⟩ : ∃ lam, (lam ∈ aleph2In M.carrier ∧
      IsStationaryIn (St hG B.index_top) (early hG φ lam)) ∧ ∀ β ∈ lam,
        ¬ IsStationaryIn (St hG B.index_top) (early hG φ β) := by
    obtain ⟨β, hβ, h⟩ := hex
    induction β using ZFSet.inductionOn with
    | _ β ih =>
    by_cases h' : ∃ β' ∈ β, IsStationaryIn (St hG B.index_top) (early hG φ β')
    · obtain ⟨β', hβ', h'⟩ := h'
      exact ih β' hβ' (ho2.isTransitive _ hβ hβ') h'
    · push Not at h'
      exact ⟨β, ⟨hβ, h⟩, h'⟩
  have hlamN := ground_subset hG B.index_top (trans aleph2In_mem hlam)
  have hmem {β : ZFSet.{u}} (hβ : β ∈ St hG B.index_top) := early_mem hG hφ.mem hβ
  rcases isLim_or_succ (ho2.mem hlam) with hl | ⟨κ, hκ, rfl⟩
  · refine ⟨_, hmem hlamN, hsub, hst, lam, hlam, hl, .inr ⟨fun x hx s a D hm ↦
      (mem_early hG hφ hm).mp hx, fun β hβ ↦ ?_⟩⟩
    by_contra! hno
    refine hmin β hβ (hst.mono (fun x hx ↦ ?_) (hsub.trans hs.1))
    obtain ⟨s, a, D, hm⟩ := hφ.exists_member (hsub hx)
    obtain ⟨ρ, hρ, h⟩ := (mem_early hG hφ hm).mp hx
    refine (mem_early hG hφ hm).mpr ⟨ρ, ?_, h⟩
    have hlo := ho2.mem hlam
    rcases (hlo.mem hρ).mem_trichotomous (hlo.mem hβ) with h' | h' | h'
    · exact h'
    · exact (hno x hx s a D hm ρ hρ h (h' ▸ fun _ h ↦ h)).elim
    · exact (hno x hx s a D hm ρ hρ h ((hlo.mem hρ).isTransitive _ h')).elim
  · have hκ2 := ho2.isTransitive _ hlam hκ
    have hκN := ground_subset hG B.index_top (trans aleph2In_mem hκ2)
    have h₁ := isStationaryIn_diff hst (hsub.trans hs.1) (hmin κ hκ)
    have h₂ (x : ZFSet.{u}) (hx : x ∈ ZFSet.sep (· ∉ early hG φ κ) (early hG φ (insert κ κ)))
        (s a D : ZFSet.{u}) (hm : Member φ x s a D) : HasLevel hG κ s := by
      obtain ⟨hx, hx'⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨ρ, hρ, h⟩ := (mem_early hG hφ hm).mp hx
      rcases ZFSet.mem_insert_iff.mp hρ with rfl | hρ
      · exact h
      · exact (hx' ((mem_early hG hφ hm).mpr ⟨ρ, hρ, h⟩)).elim
    have hκe := hmem hκN
    refine ⟨_, sep_mem_of_definable (by tvdef) (hmem hlamN), fun x hx ↦
      hsub (ZFSet.mem_sep.mp hx).1, h₁, κ, hκ2, ?_, .inl h₂⟩
    obtain ⟨x, hx, -⟩ := h₁.2 _ (isClubIn_above zero_mem_aleph1).1 (isClubIn_above
      zero_mem_aleph1).2
    obtain ⟨s, a, D, hm⟩ := hφ.exists_member (hsub (ZFSet.mem_sep.mp hx).1)
    exact ((h₂ x hx s a D hm).mem hG (hsO hm) (B.index_lt hκ2)).1

end TopologyByExample.Forcing.EfimovTree
