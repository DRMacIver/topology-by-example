/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.EfimovTree.Nodes
public import TopologyByExample.Forcing.IndependentSplitting.LastModel
import TopologyByExample.Forcing.CohenSymmetry.Bounds

/-!
# Families of nodes

A family consists of nodes `(s, a)` indexed by a stationary set of countable ordinals. The tests
to be split are finite sets of places. They include singleton first differences when the branches
have short initial segments appearing at earlier indices.

* `IsFamily`, `Drops`, `Avoids`, `Splits`;
* `exists_code`: under the continuum hypothesis the nodes have countable ordinals as codes;
* `exists_threshold`: the least stage at which stationarily many members of the family appear.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovTree

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs

variable {M : CTM.{u}} {U : BookFrame M} {B : Book M U} {G : Set ZFSet.{u}}
  {T : Set ZFSet.{u}} [TransitiveModel T]
  {O I d c g α β γ δ κ lam a b s s' t t' e i n u' w x φ C ρ : ZFSet.{u}}

/-! ### Families -/

/-- A first difference with an earlier member, below its index and the cut `τ`. -/
def Drops (τ w s' s e : ZFSet.{u}) : Prop :=
  e ∈ w ∧ e ∈ τ ∧ (e ∈ s ↔ e ∉ s') ∧ ∀ z ∈ e, z ∈ s ↔ z ∈ s'

/-- The node `(s, a)` is the member of `φ` with index `x`. -/
def Member (φ x s a : ZFSet.{u}) : Prop :=
  ZFSet.pair x (ZFSet.pair s a) ∈ φ

/-- The nodes have length at least `x ∩ δ`, and if `δ` is countable the lengths are bounded
by `γ`. -/
structure IsFamily (T : Set ZFSet.{u}) [TransitiveModel T] (δ γ φ : ZFSet.{u}) : Prop where
  mem : φ ∈ T
  unique : ∀ x p q, ZFSet.pair x p ∈ φ → ZFSet.pair x q ∈ φ → p = q
  form : ∀ x p, ZFSet.pair x p ∈ φ → x ∈ aleph1In T ∧ ∃ s ∈ T, ∃ a ∈ aleph1In T,
    p = ZFSet.pair s a ∧ s ⊆ a ∧ (∀ e ∈ x, e ∈ δ → e ∈ a) ∧ (δ = aleph1In T ∨ a ⊆ γ)
  bound : δ ∈ insert (aleph1In T) (aleph1In T)
  bound' : γ ∈ aleph1In T

theorem IsFamily.member (h : IsFamily T δ γ φ) (hm : Member φ x s a) :
    x ∈ aleph1In T ∧ s ∈ T ∧ a ∈ aleph1In T ∧ s ⊆ a ∧
      (∀ e ∈ x, e ∈ δ → e ∈ a) ∧ (δ = aleph1In T ∨ a ⊆ γ) := by
  obtain ⟨hx, s', hs, a', ha, he, h'⟩ := h.form _ _ hm
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hx, hs, ha, h'⟩

theorem IsFamily.member_unique (h : IsFamily T δ γ φ) (hm : Member φ x s a)
    (hm' : Member φ x s' b) : s = s' ∧ a = b :=
  ZFSet.pair_inj.mp (h.unique _ _ _ hm hm')

theorem IsFamily.exists_member (h : IsFamily T δ γ φ) (hx : x ∈ dom φ) :
    ∃ s a, Member φ x s a := by
  obtain ⟨p, hp⟩ := mem_dom.mp hx
  obtain ⟨-, s, -, a, -, rfl, -⟩ := h.form _ _ hp
  exact ⟨s, a, hp⟩

theorem mem_dom_of_member (hm : Member φ x s a) : x ∈ dom φ := mem_dom.mpr ⟨_, hm⟩

/-- The node `(s, a)` avoids one side at the place `e`, if the level is at least `n`. -/
def Avoids (M : CTM.{u}) (I d c g s a n i e : ZFSet.{u}) : Prop :=
  ∀ C, Along M (aleph1In M.carrier) I d c g s C → ∀ m ∈ ZFSet.omega.{u}, LevelAt I C s a e m →
    (∀ z ∈ n, z ∈ m) → ¬(ZFSet.pair a e ∈ C ↔ ∅ ∈ i)

/-- The node `(s, b)` splits every finite set in some cofinal subfamily on each side. -/
def Splits (M : CTM.{u}) (I d c g s b : ZFSet.{u}) (K : ZFSet.{u} → Prop) : Prop :=
  ∀ C, Along M (aleph1In M.carrier) I d c g s C →
    (∀ k ∈ ZFSet.omega.{u}, ∃ L, K L ∧ ∀ e ∈ L,
      ∃ n ∈ ZFSet.omega.{u}, k ∈ n ∧ LevelAt I C s b e n) →
      ∀ (P : Prop), ∀ k ∈ ZFSet.omega.{u}, ∃ L, K L ∧ ∀ e ∈ L,
        (∃ n ∈ ZFSet.omega.{u}, k ∈ n ∧ LevelAt I C s b e n) ∧ (ZFSet.pair b e ∈ C ↔ P)

/-! ### Codes for nodes -/

/-- The ordinal `t` is a code for `(s, a)`. -/
def CodeOf (e s a t : ZFSet.{u}) : Prop := ZFSet.pair (ZFSet.pair s a) t ∈ e

/-- An injection coding nodes, total on the designated family of first coordinates. -/
structure IsCoding (T : Set ZFSet.{u}) [TransitiveModel T] (e : ZFSet.{u})
    (Z : Set ZFSet.{u} := T) : Prop where
  mem : e ∈ T
  total : ∀ s ∈ Z, ∀ a ∈ aleph1In T, s ⊆ a → ∃ t ∈ aleph1In T, CodeOf e s a t
  inj : ∀ {s a s' a' t}, CodeOf e s a t → CodeOf e s' a' t → s = s' ∧ a = a'
  range : ∀ {s a t}, CodeOf e s a t → s ∈ T ∧ s ⊆ aleph1In T ∧ a ∈ aleph1In T

/-- Any small family of first coordinates admits a coding, with no hypothesis on the continuum. -/
theorem exists_code_for {X : ZFSet.{u}} {Z : Set ZFSet.{u}} (hX : X ∈ T)
    (hXS : SmallIn T X) (hXO : ∀ s ∈ X, s ⊆ aleph1In T)
    (hZ : ∀ s ∈ Z, ∀ a ∈ aleph1In T, s ⊆ a → s ∈ X) :
    ∃ e, IsCoding T e Z := by
  have hO := aleph1In_mem (M := T)
  obtain ⟨e, he, hef, hei⟩ : HasInjectionIn T (ZFSet.prod X (aleph1In T)) (aleph1In T) :=
    hasInjectionIn_prod_of_bounds hO isCardinalIn_aleph1In omega_subset_aleph1In hX hO hXS
      (hasInjectionIn_refl hO)
  refine ⟨e, he, fun s hs a ha hsa ↦ ?_, fun h h' ↦ ZFSet.pair_inj.mp
    (hei _ (ZFSet.pair_mem_prod.mp (hef.1 h)).1 _ (ZFSet.pair_mem_prod.mp (hef.1 h')).1 _
      (ZFSet.pair_mem_prod.mp (hef.1 h)).2 h h'), fun h ↦ ?_⟩
  · have hp : ZFSet.pair s a ∈ ZFSet.prod X (aleph1In T) :=
      ZFSet.pair_mem_prod.mpr ⟨hZ s hs a ha hsa, ha⟩
    exact ⟨_, apply_mem_codomain hef hp, pair_apply_mem (isFunction_of_isFunc hef)
      ((dom_eq_of_isFunc hef).symm ▸ hp)⟩
  · obtain ⟨hs, ha⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hef.1 h)).1
    exact ⟨trans hX hs, hXO _ hs, ha⟩

/-- Under the continuum hypothesis all nodes have countable ordinals as codes. -/
theorem exists_code (hCH : CHIn T) : ∃ e, IsCoding T e := by
  have hO := aleph1In_mem (M := T)
  exact exists_code_for (cntSubsetsIn_mem hO)
    (CohenSymmetry.smallIn_countable_subsets (M := T) (hasInjectionIn_refl hO) hO hCH)
    (fun _ hs ↦ ((mem_cntSubsetsIn hO).mp hs).2.1) fun _ hs _ ha hsa ↦
      (mem_cntSubsetsIn hO).mpr ⟨hs, fun _ hz ↦ mem_aleph1_trans (hsa hz) ha,
        isCountableIn_of_subset hs (trans hO ha) hsa (isCountableIn_of_mem_aleph1In ha)⟩

/-! ### Stages -/

variable (hG : IsGeneric (B.poset B.index_top) G)

/-- A subset of a small ground-model set appears in some stage above any prescribed one. -/
theorem exists_later_subset [Book.Ccc B] (hα : α ∈ aleph2In M.carrier) (hO : O ∈ M.carrier)
    (hi : HasInjectionIn M.carrier O (aleph1In M.carrier))
    (hx : x ∈ St hG B.index_top) (hxs : x ⊆ O) :
    ∃ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier), α ⊆ β ∧ x ∈ St hG (B.index_lt hβ) := by
  obtain ⟨β, hβ, hb⟩ := exists_stage_of_subset hG hO hi hx hxs
  have hγ := union_mem_of_isOrdinal isOrdinal_aleph2In hα hβ
  exact ⟨_, hγ, fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz),
    st_mono hG (B.index_lt hγ) (B.index_lt hβ) (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hb⟩

/-- Node bounds in terms of the countable ordinals of the ground model. -/
theorem IsFamily.at_top [Book.Ccc B]
    (h : IsFamily (St hG B.index_top) δ γ φ) (hm : Member φ x s a) :
    x ∈ aleph1In M.carrier ∧ a ∈ aleph1In M.carrier ∧ s ⊆ a ∧
    s ∈ powersetIn (St hG B.index_top) (aleph1In M.carrier) ∧
    (∀ e ∈ x, e ∈ δ → e ∈ a) ∧ (δ = aleph1In M.carrier ∨ a ⊆ γ) := by
  obtain ⟨hx, hs, ha, hsa, h₁, h₂⟩ := h.member hm
  rw [aleph1_st] at hx ha h₂
  exact ⟨hx, ha, hsa, (mem_powersetIn (ground_subset hG _ aleph1In_mem)).mpr
    ⟨hs, fun _ hz ↦ mem_aleph1_trans (hsa hz) ha⟩, h₁, h₂⟩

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
theorem exists_hasLevel_top [Book.Ccc B]
    (hs : s ∈ St hG B.index_top) (hsO : s ⊆ aleph1In M.carrier) :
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
    ∃ a ∈ aleph1In M.carrier, Member φ x s a ∧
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

theorem mem_early [Book.Ccc B] (hφ : IsFamily (St hG B.index_top) δ γ φ) (hm : Member φ x s a) :
    x ∈ early hG φ β ↔ ∃ ρ ∈ β, HasLevel hG ρ s := by
  have hO := aleph1_st hG B.index_top
  constructor
  · intro h
    obtain ⟨-, s', -, a', -, h₁, h₂⟩ := ZFSet.mem_sep.mp h
    exact (hφ.member_unique hm h₁).1 ▸ h₂
  · intro h
    obtain ⟨-, hs, ha, hsa, -⟩ := hφ.member hm
    exact ZFSet.mem_sep.mpr ⟨mem_dom_of_member hm, s, (mem_powersetIn (ground_subset hG _
      aleph1In_mem)).mpr ⟨hs, fun z hz ↦ hO ▸ mem_aleph1_trans (hsa hz) ha⟩, a, hO ▸ ha, hm, h⟩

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
theorem exists_threshold [Book.Ccc B] (hφ : IsFamily (St hG B.index_top) δ γ φ)
    (hs : IsStationaryIn (St hG B.index_top) (dom φ)) :
    ∃ A ∈ St hG B.index_top, A ⊆ dom φ ∧ IsStationaryIn (St hG B.index_top) A ∧
      ∃ κ ∈ aleph2In M.carrier, IsLim κ ∧
        ((∀ x ∈ A, ∀ s a, Member φ x s a → HasLevel hG κ s) ∨
          (∀ x ∈ A, ∀ s a, Member φ x s a → ∃ ρ ∈ κ, HasLevel hG ρ s) ∧
            ∀ β ∈ κ, ∃ x ∈ A, ∃ s a, Member φ x s a ∧ ∃ ρ ∈ κ, HasLevel hG ρ s ∧ β ⊆ ρ) := by
  classical
  have hO := aleph1_st hG B.index_top
  have hON := ground_subset hG B.index_top (aleph1In_mem (M := M.carrier))
  have hsO {x s a : ZFSet.{u}} (hm : Member φ x s a) : s ⊆ aleph1In M.carrier := fun z hz ↦
    let h := hφ.member hm
    hO ▸ mem_aleph1_trans (h.2.2.2.1 hz) h.2.2.1
  have ho2 := isOrdinal_aleph2In (M := M.carrier)
  have hsub {β : ZFSet.{u}} : early hG φ β ⊆ dom φ := ZFSet.sep_subset
  have hex : ∃ β ∈ aleph2In M.carrier, IsStationaryIn (St hG B.index_top) (early hG φ β) := by
    let X := ZFSet.sep (fun s ↦ ∃ x ∈ dom φ, ∃ a ∈ aleph1In M.carrier,
      Member φ x s a) (powersetIn (St hG B.index_top) (aleph1In M.carrier))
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
          Member φ x s a) hX hON (by
            unfold Member
            generalize aleph1In M.carrier = O at *
            tvdef) fun s hs' ↦ by
          obtain ⟨-, x, hx, h⟩ := ZFSet.mem_sep.mp hs'
          exact ⟨x, hO ▸ hs.1 hx, h⟩
      refine ⟨f, hf, hO.symm ▸ hff, fun s hs' s' hs'' x _ h h' ↦ ?_⟩
      have hfn := isFunction_of_isFunc hff
      obtain ⟨a, -, h₁⟩ := hfs s hs'
      obtain ⟨a', -, h₂⟩ := hfs s' hs''
      rw [apply_eq_of_mem hfn h] at h₁
      rw [apply_eq_of_mem hfn h'] at h₂
      exact (hφ.member_unique h₁ h₂).1
    obtain ⟨β, hβ, hl, h⟩ := exists_limit_stage_subset hG hX (fun s hs' ↦
      ((mem_powersetIn hON).mp (ZFSet.mem_sep.mp hs').1).2) hXi
    refine ⟨insert β β, succ_mem_aleph2In hβ, hs.mono (fun x hx ↦ ?_) (hsub.trans hs.1)⟩
    obtain ⟨s, a, hm⟩ := hφ.exists_member hx
    obtain ⟨-, hsT, ha, -⟩ := hφ.member hm
    obtain ⟨ρ, -, h₁, h₂⟩ := exists_hasLevel hG (hsO hm) (B.index_lt hβ) hl (h s
      (ZFSet.mem_sep.mpr ⟨(mem_powersetIn hON).mpr ⟨hsT, hsO hm⟩, x, hx, a, hO ▸ ha,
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
  · refine ⟨_, hmem hlamN, hsub, hst, lam, hlam, hl, .inr ⟨fun x hx s a hm ↦
      (mem_early hG hφ hm).mp hx, fun β hβ ↦ ?_⟩⟩
    by_contra! hno
    refine hmin β hβ (hst.mono (fun x hx ↦ ?_) (hsub.trans hs.1))
    obtain ⟨s, a, hm⟩ := hφ.exists_member (hsub hx)
    obtain ⟨ρ, hρ, h⟩ := (mem_early hG hφ hm).mp hx
    refine (mem_early hG hφ hm).mpr ⟨ρ, ?_, h⟩
    have hlo := ho2.mem hlam
    rcases (hlo.mem hρ).mem_trichotomous (hlo.mem hβ) with h' | h' | h'
    · exact h'
    · exact (hno x hx s a hm ρ hρ h (h' ▸ fun _ h ↦ h)).elim
    · exact (hno x hx s a hm ρ hρ h ((hlo.mem hρ).isTransitive _ h')).elim
  · have hκ2 := ho2.isTransitive _ hlam hκ
    have hκN := ground_subset hG B.index_top (trans aleph2In_mem hκ2)
    have h₁ := isStationaryIn_diff hst (hsub.trans hs.1) (hmin κ hκ)
    have h₂ (x : ZFSet.{u}) (hx : x ∈ ZFSet.sep (· ∉ early hG φ κ) (early hG φ (insert κ κ)))
        (s a : ZFSet.{u}) (hm : Member φ x s a) : HasLevel hG κ s := by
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
    obtain ⟨s, a, hm⟩ := hφ.exists_member (hsub (ZFSet.mem_sep.mp hx).1)
    exact ((h₂ x hx s a hm).mem hG (hsO hm) (B.index_lt hκ2)).1

end TopologyByExample.Forcing.EfimovTree
