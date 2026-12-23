/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.GoodnessModels3.External
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# Families of guessed proposals in a transitive model

Let `𝓕` be a set in a transitive model which gives each place `δ` in an ordinal a family of
proposals. A proposal is a set of pairs `(s, (σ, Y))`, where `s` is a finite set of natural numbers,
`σ` is a stem of a label and `Y` is a finite set of points. Further sets in the model give the
indices of each place, tell which points miss an index, and which points are hit at a place. We show
that the requirements of all these proposals form sets in the model.

* `GuessData`, `GuessData.GoodAtPlace`: the sets in the model, and good places;
* `GuessData.TreatedBy`: a family of sets of natural numbers treats the proposals at a place;
* `GuessData.IsTables`, `GuessData.In.exists_tables`: the tables of the requirements.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

open Set

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel IndependentSplitting

/-- Sets which describe families of proposals for the places in an ordinal. -/
structure GuessData where
  /-- The ordinal of the places. -/
  places : ZFSet.{u}
  /-- The labels. -/
  labels : ZFSet.{u}
  /-- The pairs of a proposal and its place. -/
  family : ZFSet.{u}
  /-- The set of all pairs `(σ, Y)` of a stem and a finite set of points. -/
  items : ZFSet.{u}
  /-- The pairs of an index and its place. -/
  indices : ZFSet.{u}
  /-- The triples `((y, H), δ)` such that the point `y` misses the index `H` at the place `δ`. -/
  missing : ZFSet.{u}
  /-- The pairs of a point and a place at which it is hit. -/
  hitting : ZFSet.{u}

namespace GuessData

/-- The data belong to a transitive model. -/
structure In (d : GuessData.{u}) (N : Set ZFSet.{u}) : Prop where
  places : d.places ∈ N
  ordinal : ZFSet.IsOrdinal d.places
  labels : d.labels ∈ N
  family : d.family ∈ N
  items : d.items ∈ N
  indices : d.indices ∈ N
  missing : d.missing ∈ N
  hitting : d.hitting ∈ N
  /-- The items are pairs of a set and a finite set. -/
  finite : ∀ σ Y, ZFSet.pair σ Y ∈ d.items → {y | y ∈ Y}.Finite
  /-- The proposals consist of pairs of a finite set of natural numbers and an item. -/
  subset : ∀ g δ, ZFSet.pair g δ ∈ d.family → g ⊆ ZFSet.prod (fins ZFSet.omega) d.items

variable (d : GuessData.{u})

/-- The proposal given by `g` at the place `δ` for the label `z`. -/
def proposal (δ g z : ZFSet.{u}) :
    Proposal {H : ZFSet.{u} // ZFSet.pair H δ ∈ d.indices} ZFSet.{u} :=
  fun H ↦ {q | ∃ σ Y, ZFSet.pair (code q.1) (ZFSet.pair σ Y) ∈ g ∧ StemOf z σ ∧
    (∀ y, y ∈ Y ↔ y ∈ q.2) ∧ ∀ y ∈ Y, ZFSet.pair (ZFSet.pair y H.val) δ ∈ d.missing}

/-- The proposals at the place `δ`. -/
def proposals (δ : ZFSet.{u}) :
    Set (Proposal {H : ZFSet.{u} // ZFSet.pair H δ ∈ d.indices} ZFSet.{u}) :=
  {p | ∃ g z, ZFSet.pair g δ ∈ d.family ∧ z ∈ d.labels ∧ p = d.proposal δ g z}

/-- The points which are hit at the place `δ`. -/
def hitSet (δ : ZFSet.{u}) : Set ZFSet.{u} := {y | ZFSet.pair y δ ∈ d.hitting}

/-- The requirements of all proposals at places before `δ`, and their requirements for the hit
points. -/
def earlier (δ : ZFSet.{u}) : Set (Set (Finset ℕ)) :=
  {S | ∃ ξ ∈ δ, S ∈ Proposal.reqs (d.proposals ξ) ∪ Proposal.hits (d.hitSet ξ) '' d.proposals ξ}

/-- The proposals at the place `δ` are good, together with all requirements from earlier places. -/
def GoodAtPlace (B δ : ZFSet.{u}) : Prop :=
  Proposal.Good (nset '' {A | A ∈ B}) (d.earlier δ) (d.proposals δ)
    (fun H ↦ {y | ¬ZFSet.pair (ZFSet.pair y H.val) δ ∈ d.missing}) (d.hitSet δ)

/-- The family `D` treats the proposals at the place `δ`. -/
def TreatedBy (D δ : ZFSet.{u}) : Prop :=
  ∀ g, ZFSet.pair g δ ∈ d.family → ∀ z ∈ d.labels,
    (∀ H, ZFSet.pair H δ ∈ d.indices → ∀ A ∈ D, ∃ s σ Y, ZFSet.pair s (ZFSet.pair σ Y) ∈ g ∧
      s ⊆ A ∧ StemOf z σ ∧ ∀ y ∈ Y, ZFSet.pair (ZFSet.pair y H) δ ∈ d.missing) →
    ∀ A ∈ D, ∃ s σ Y, ZFSet.pair s (ZFSet.pair σ Y) ∈ g ∧ s ⊆ A ∧ StemOf z σ ∧
      ∀ y ∈ Y, ZFSet.pair y δ ∈ d.hitting

variable {d} {N : Set ZFSet.{u}} [TransitiveModel N] {B D K O e h δ g z : ZFSet.{u}}

/-- Being a stem of a label, with quantifiers over sets in the model. -/
def StemIn (z σ : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega.{u}, ∃ a ∈ fins ZFSet.omega, σ = ZFSet.pair n a ∧ ∀ x ∈ ZFSet.omega.{u},
    x ∈ a ↔ x ∈ z ∧ x ∈ n

theorem stemIn_iff {σ : ZFSet.{u}} : StemIn z σ ↔ StemOf z σ := by
  constructor
  · rintro ⟨n, hn, a, ha, rfl, h1⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨n, congrArg _ (ZFSet.ext fun x ↦ ?_)⟩
    rw [ZFSet.mem_inter]
    exact ⟨fun hx ↦ (h1 x ((mem_fins.mp ha).1 hx)).mp hx,
      fun hx ↦ (h1 x (zfNat_subset_omega n hx.2)).mpr hx⟩
  · rintro ⟨n, rfl⟩
    refine ⟨_, zfNat_mem_omega n, _, mem_fins.mpr ⟨fun x hx ↦ zfNat_subset_omega n
      (ZFSet.mem_inter.mp hx).2, (finite_zfNat n).subset fun x hx ↦ (ZFSet.mem_inter.mp hx).2⟩,
        rfl, fun x _ ↦ ZFSet.mem_inter⟩

/-- The set `s` belongs to the requirement of the index `H` for the proposal `g` and the label `z`
at the place `δ`. -/
def InReq (d : GuessData.{u}) (g z δ H s : ZFSet.{u}) : Prop :=
  ∃ σ ∈ ZFSet.sUnion (ZFSet.sUnion d.items), ∃ Y ∈ ZFSet.sUnion (ZFSet.sUnion d.items),
    ZFSet.pair s (ZFSet.pair σ Y) ∈ g ∧ StemIn z σ ∧
      ∀ y ∈ Y, ZFSet.pair (ZFSet.pair y H) δ ∈ d.missing

/-- The set `s` belongs to the requirement for the hit points for the proposal `g` and the label `z`
at the place `δ`. -/
def InHits (d : GuessData.{u}) (g z δ s : ZFSet.{u}) : Prop :=
  ∃ H ∈ ZFSet.sUnion (ZFSet.sUnion d.indices), ZFSet.pair H δ ∈ d.indices ∧
    ∃ σ ∈ ZFSet.sUnion (ZFSet.sUnion d.items), ∃ Y ∈ ZFSet.sUnion (ZFSet.sUnion d.items),
      ZFSet.pair s (ZFSet.pair σ Y) ∈ g ∧ StemIn z σ ∧
        (∀ y ∈ Y, ZFSet.pair (ZFSet.pair y H) δ ∈ d.missing) ∧
          ∀ y ∈ Y, ZFSet.pair y δ ∈ d.hitting

/-- The components of a pair in `x` belong to the double union of `x`. -/
theorem mem_field {a b x : ZFSet.{u}} (h : ZFSet.pair a b ∈ x) :
    a ∈ ZFSet.sUnion (ZFSet.sUnion x) ∧ b ∈ ZFSet.sUnion (ZFSet.sUnion x) :=
  ⟨ZFSet.mem_sUnion.mpr ⟨{a, b}, ZFSet.mem_sUnion.mpr ⟨_, h, by simp [ZFSet.pair]⟩, by simp⟩,
    ZFSet.mem_sUnion.mpr ⟨{a, b}, ZFSet.mem_sUnion.mpr ⟨_, h, by simp [ZFSet.pair]⟩, by simp⟩⟩

theorem mem_items
    (hsub : ∀ g δ, ZFSet.pair g δ ∈ d.family → g ⊆ ZFSet.prod (fins ZFSet.omega) d.items)
    {g δ s σ Y : ZFSet.{u}} (hg : ZFSet.pair g δ ∈ d.family)
    (h : ZFSet.pair s (ZFSet.pair σ Y) ∈ g) : ZFSet.pair σ Y ∈ d.items :=
  (ZFSet.pair_mem_prod.mp (hsub g δ hg h)).2

section Requirements

variable {S H : ZFSet.{u}} (hfin : ∀ σ Y, ZFSet.pair σ Y ∈ d.items → {y | y ∈ Y}.Finite)
  (hsub : ∀ g δ, ZFSet.pair g δ ∈ d.family → g ⊆ ZFSet.prod (fins ZFSet.omega) d.items)
  (hg : ZFSet.pair g δ ∈ d.family)

include hfin hsub hg

theorem reqSet_eq_req (hH : ZFSet.pair H δ ∈ d.indices)
    (h : ∀ s ∈ fins ZFSet.omega, s ∈ S ↔ d.InReq g z δ H s) :
    reqSet S = Proposal.req (d.proposal δ g z) ⟨H, hH⟩ := by
  ext s
  refine (h _ code_mem_fins).trans ⟨?_, ?_⟩
  · rintro ⟨σ, -, Y, -, h1, h2, h3⟩
    exact ⟨(s, (hfin σ Y (mem_items hsub hg h1)).toFinset), ⟨σ, Y, h1, stemIn_iff.mp h2,
      fun y ↦ (Finite.mem_toFinset _).symm, h3⟩, rfl⟩
  · rintro ⟨⟨s, T⟩, ⟨σ, Y, h1, h2, -, h3⟩, rfl⟩
    obtain ⟨h4, h5⟩ := mem_field (mem_items hsub hg h1)
    exact ⟨σ, h4, Y, h5, h1, stemIn_iff.mpr h2, h3⟩

theorem reqSet_eq_hits (h : ∀ s ∈ fins ZFSet.omega, s ∈ S ↔ d.InHits g z δ s) :
    reqSet S = Proposal.hits (d.hitSet δ) (d.proposal δ g z) := by
  ext s
  refine (h _ code_mem_fins).trans ⟨?_, ?_⟩
  · rintro ⟨H, -, hH, σ, -, Y, -, h1, h2, h3, h4⟩
    refine ⟨⟨H, hH⟩, (hfin σ Y (mem_items hsub hg h1)).toFinset, ⟨σ, Y, h1, stemIn_iff.mp h2,
      fun y ↦ (Finite.mem_toFinset _).symm, h3⟩, fun y hy ↦ h4 y ((Finite.mem_toFinset _).mp hy)⟩
  · rintro ⟨H, T, ⟨σ, Y, h1, h2, h3, h4⟩, h5⟩
    obtain ⟨h6, h7⟩ := mem_field (mem_items hsub hg h1)
    exact ⟨H.val, (mem_field H.property).1, H.property, σ, h6, Y, h7, h1, stemIn_iff.mpr h2, h4,
      fun y hy ↦ h5 y ((h3 y).mp hy)⟩

end Requirements

/-- The sets `Q`, `at'`, `rq` and `ht` consist of the proposals with labels and places, of the pairs
of these and their places, and of their requirements for the indices and for the hit points. -/
structure IsTables (N : Set ZFSet.{u}) [TransitiveModel N] (d : GuessData.{u})
    (Q at' rq ht : ZFSet.{u}) : Prop where
  /-- The proposals with labels and places. -/
  prop_iff : ∀ {g z δ : ZFSet.{u}}, δ ∈ d.places → (ZFSet.pair (ZFSet.pair g z) δ ∈ Q ↔
    ZFSet.pair g δ ∈ d.family ∧ z ∈ d.labels)
  /-- Their places. -/
  place_iff : ∀ {q δ : ZFSet.{u}}, ZFSet.pair q δ ∈ at' ↔ δ ∈ d.places ∧ ∃ g z,
    q = ZFSet.pair (ZFSet.pair g z) δ ∧ ZFSet.pair g δ ∈ d.family ∧ z ∈ d.labels
  /-- The requirements for the indices. -/
  req_iff : ∀ {g z δ S : ZFSet.{u}}, ZFSet.pair (ZFSet.pair g z) δ ∈ Q →
    (ZFSet.pair (ZFSet.pair (ZFSet.pair g z) δ) S ∈ rq ↔ S ∈ powersetIn N (fins ZFSet.omega) ∧
      ∃ H, ZFSet.pair H δ ∈ d.indices ∧ ∀ s ∈ fins ZFSet.omega, s ∈ S ↔ d.InReq g z δ H s)
  /-- The requirements for the hit points. -/
  hits_iff : ∀ {g z δ S : ZFSet.{u}}, ZFSet.pair (ZFSet.pair g z) δ ∈ Q →
    (ZFSet.pair (ZFSet.pair (ZFSet.pair g z) δ) S ∈ ht ↔ S ∈ powersetIn N (fins ZFSet.omega) ∧
      ∀ s ∈ fins ZFSet.omega, s ∈ S ↔ d.InHits g z δ s)
  /-- The requirements are sets of finite sets. -/
  hits_mem : ∀ q S, ZFSet.pair q S ∈ ht → S ∈ powersetIn N (fins ZFSet.omega)

/-- The proposals with labels and places and their requirements form sets in the model. -/
theorem In.exists_tables (hd : d.In N) :
    ∃ Q ∈ N, ∃ at' ∈ N, ∃ rq ∈ N, ∃ ht ∈ N, d.IsTables N Q at' rq ht := by
  obtain ⟨hΔ, hΔo, hZ, hF, hI, hJ, hM, hH, hfin, hsub⟩ := hd
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hfω : fins ZFSet.omega.{u} ∈ N := fins_mem hω
  have hSN := requirements_mem (N := N)
  -- the proposals with a label and a place
  let U := ZFSet.sUnion (ZFSet.sUnion d.family)
  have hU : U ∈ N := sUnion_mem (sUnion_mem hF)
  have hgU {g δ : ZFSet.{u}} (hg : ZFSet.pair g δ ∈ d.family) : g ∈ U :=
    ZFSet.mem_sUnion.mpr ⟨{g, δ}, ZFSet.mem_sUnion.mpr ⟨_, hg, by simp [ZFSet.pair]⟩, by simp⟩
  have hV : ZFSet.sUnion (ZFSet.sUnion d.indices) ∈ N := sUnion_mem (sUnion_mem hJ)
  have hY₀ : ZFSet.sUnion (ZFSet.sUnion d.items) ∈ N := sUnion_mem (sUnion_mem hI)
  have hUZ := prod_mem hU hZ
  have hUZΔ := prod_mem hUZ hΔ
  let Q := ZFSet.sep (fun q ↦ ∃ g ∈ U, ∃ z ∈ d.labels, ∃ δ ∈ d.places,
    q = ZFSet.pair (ZFSet.pair g z) δ ∧ ZFSet.pair g δ ∈ d.family)
    (ZFSet.prod (ZFSet.prod U d.labels) d.places)
  have hQ : Q ∈ N := sep_mem_of_definable (by tvdef) hUZΔ
  have hQm {g z δ : ZFSet.{u}} (hδ : δ ∈ d.places) :
      ZFSet.pair (ZFSet.pair g z) δ ∈ Q ↔ ZFSet.pair g δ ∈ d.family ∧ z ∈ d.labels := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, g', -, z', hz, δ', -, h1, h2⟩
      obtain ⟨h3, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
      exact ⟨h2, hz⟩
    · rintro ⟨h1, h2⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hgU h1, h2⟩, hδ⟩, g, hgU h1, z, h2,
        δ, hδ, rfl, h1⟩
  let at' := ZFSet.sep (fun x ↦ ∃ q ∈ Q, ∃ δ ∈ d.places, ∃ a ∈ ZFSet.prod U d.labels,
    x = ZFSet.pair q δ ∧ q = ZFSet.pair a δ) (ZFSet.prod Q d.places)
  have hat : at' ∈ N := sep_mem_of_definable (by tvdef) (prod_mem hQ hΔ)
  have hatm {q δ : ZFSet.{u}} : ZFSet.pair q δ ∈ at' ↔ δ ∈ d.places ∧ ∃ g z,
      q = ZFSet.pair (ZFSet.pair g z) δ ∧ ZFSet.pair g δ ∈ d.family ∧ z ∈ d.labels := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, q', hq, δ', hδ, a, ha, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨g, -, z, -, rfl⟩ := ZFSet.mem_prod.mp ha
      subst h2
      exact ⟨hδ, g, z, rfl, (hQm hδ).mp hq⟩
    · rintro ⟨hδ, g, z, rfl, h1, h2⟩
      have h3 := (hQm hδ).mpr ⟨h1, h2⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨h3, hδ⟩, _, h3, δ, hδ, _,
        ZFSet.pair_mem_prod.mpr ⟨hgU h1, h2⟩, rfl, rfl⟩
  -- the requirements
  have hQS := prod_mem hQ hSN
  let rq := ZFSet.sep (fun x ↦ ∃ g ∈ U, ∃ z ∈ d.labels, ∃ δ ∈ d.places,
    ∃ S ∈ powersetIn N (fins ZFSet.omega), x = ZFSet.pair (ZFSet.pair (ZFSet.pair g z) δ) S ∧
      ∃ H ∈ ZFSet.sUnion (ZFSet.sUnion d.indices), ZFSet.pair H δ ∈ d.indices ∧
        ∀ s ∈ fins ZFSet.omega, s ∈ S ↔ d.InReq g z δ H s)
    (ZFSet.prod Q (powersetIn N (fins ZFSet.omega)))
  have hrq : rq ∈ N := by
    refine sep_mem_of_definable ?_ hQS
    unfold InReq StemIn
    tvdef
  let ht := ZFSet.sep (fun x ↦ ∃ g ∈ U, ∃ z ∈ d.labels, ∃ δ ∈ d.places,
    ∃ S ∈ powersetIn N (fins ZFSet.omega), x = ZFSet.pair (ZFSet.pair (ZFSet.pair g z) δ) S ∧
      ∀ s ∈ fins ZFSet.omega, s ∈ S ↔ d.InHits g z δ s)
    (ZFSet.prod Q (powersetIn N (fins ZFSet.omega)))
  have hht : ht ∈ N := by
    refine sep_mem_of_definable ?_ hQS
    unfold InHits StemIn
    tvdef
  have hrqm {g z δ S : ZFSet.{u}} (hq : ZFSet.pair (ZFSet.pair g z) δ ∈ Q) :
      ZFSet.pair (ZFSet.pair (ZFSet.pair g z) δ) S ∈ rq ↔ S ∈ powersetIn N (fins ZFSet.omega) ∧
        ∃ H, ZFSet.pair H δ ∈ d.indices ∧ ∀ s ∈ fins ZFSet.omega, s ∈ S ↔ d.InReq g z δ H s := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, g', -, z', -, δ', -, S', hS, h1, H, -, h2, h3⟩
      obtain ⟨h4, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨h5, rfl⟩ := ZFSet.pair_inj.mp h4
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h5
      exact ⟨hS, H, h2, h3⟩
    · rintro ⟨hS, H, h2, h3⟩
      obtain ⟨h4, h5⟩ := ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hq).1
      obtain ⟨h6, h7⟩ := ZFSet.pair_mem_prod.mp h4
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hS⟩, g, h6, z, h7, δ, h5, S, hS, rfl, H,
        (mem_field h2).1, h2, h3⟩
  have hhtm {g z δ S : ZFSet.{u}} (hq : ZFSet.pair (ZFSet.pair g z) δ ∈ Q) :
      ZFSet.pair (ZFSet.pair (ZFSet.pair g z) δ) S ∈ ht ↔ S ∈ powersetIn N (fins ZFSet.omega) ∧
        ∀ s ∈ fins ZFSet.omega, s ∈ S ↔ d.InHits g z δ s := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, g', -, z', -, δ', -, S', hS, h1, h3⟩
      obtain ⟨h4, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨h5, rfl⟩ := ZFSet.pair_inj.mp h4
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h5
      exact ⟨hS, h3⟩
    · rintro ⟨hS, h3⟩
      obtain ⟨h4, h5⟩ := ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hq).1
      obtain ⟨h6, h7⟩ := ZFSet.pair_mem_prod.mp h4
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hS⟩, g, h6, z, h7, δ, h5, S, hS, rfl, h3⟩
  exact ⟨Q, hQ, at', hat, rq, hrq, ht, hht, hQm, hatm, hrqm, hhtm,
    fun q S hS ↦ (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hS).1).2⟩

end GuessData

end TopologyByExample.GoodnessModels
