/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ReflectFinite

/-!
# Cuts in an indexed set of size at most the first uncountable cardinal

In a countable elementary submodel containing an injection the
initial cut agrees exactly with membership in that model. The
same calculation controls isomorphisms fixing the injection.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel PPointLimit ProperIteration PartitionTight ENS
variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B X Y U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}

/-- An indexing of the ground set X by countable ordinals. -/
structure Index (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) where
  /-- The graph of the injection. -/
  f : ZFSet.{u}
  /-- The domain is internal. -/
  domain : X ∈ V
  /-- The graph is internal. -/
  graph : f ∈ V
  /-- The image consists of countable ordinals. -/
  inj : IsInjection X (aleph1In V) f

namespace Index

variable (I₀ : Index V X) {h L : ZFSet.{u}}

/-- The initial part of an indexed set. -/
def cut (δ : ZFSet.{u}) := ZFSet.sep (fun x ↦ apply I₀.f x ∈ δ) X

/-- The cut is a ground set. -/
theorem cut_mem (hd : δ ∈ V) : I₀.cut δ ∈ V := by
  have hf := I₀.graph
  apply sep_mem_of_definable _ I₀.domain
  zfdef [Deck.def_apply (V := V)]
  exact fun _ ha _ hb ↦ apply_mem ha hb

/-- Definability of the initial part as a function of the cut. -/
theorem def_cut : Definable2 V (fun Z δ ↦ Z = I₀.cut δ) := by
  have hf := I₀.graph
  have hx := I₀.domain
  have h : DefinablePred V (fun ρ ↦ ∀ z ∈ V, z ∈ ρ 0 ↔ z ∈ X ∧ apply I₀.f z ∈ ρ 1) := by
    zfdef [Deck.def_apply (V := V)]
    exact fun _ ha _ hb ↦ apply_mem ha hb
  refine h.of_iff fun ρ hv ↦ ?_
  beta_reduce
  rw [← Chart.equal_ground (hv 0) (I₀.cut_mem (hv 1))]
  simp only [cut, ZFSet.mem_sep]

/-- Lower cuts are contained in higher ones. -/
theorem mono (h : α ⊆ δ) : I₀.cut α ⊆ I₀.cut δ :=
  fun _ h' ↦ ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp h').1, h (ZFSet.mem_sep.mp h').2⟩

/-- The initial part is countable. -/
theorem count (hd : δ ∈ aleph1In V) : IsCountableIn V (I₀.cut δ) := by
  have hf := I₀.graph
  have hv := trans aleph1In_mem hd
  have hu := I₀.cut_mem hv
  obtain ⟨g, hg, hG, he⟩ := Singular.select_rel hu hv
    (R := fun x i ↦ ZFSet.pair x i ∈ I₀.f) (by zfdef) fun _ h ↦
      ⟨_, (ZFSet.mem_sep.mp h).2, CohenSymmetry.graph I₀.inj.1 (ZFSet.mem_sep.mp h).1⟩
  refine isCountableIn_of_hasInjectionIn hu hv ⟨g, hg, hG, ?_⟩
    (isCountableIn_of_mem_aleph1In hd)
  exact fun _ hx _ hy _ hi hx' hy' ↦ I₀.inj.2 _ (ZFSet.mem_sep.mp hx).1 _
    (ZFSet.mem_sep.mp hy).1 _ (isOrdinal_aleph1In.isTransitive _ hd hi) (he _ _ hx') (he _ _ hy')

/-- The model cut gives exactly the elements in the submodel. -/
theorem at_height (N : Model V θ K) (hk : X ∈ K) (hf : I₀.f ∈ K) (hx : x ∈ X) :
    x ∈ I₀.cut (Model.height V K) ↔ x ∈ K := by
  have he := CohenSymmetry.graph I₀.inj.1 hx
  have hi := apply_mem_codomain I₀.inj.1 hx
  constructor
  · intro h
    have hv := (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp h).2).1
    have hn : ∃ y, y ∈ K := ⟨X, hk⟩
    obtain ⟨y, hy, hy', hp⟩ := pick_bounded N hk (R := fun y ↦
      ZFSet.pair y (apply I₀.f x) ∈ I₀.f) (by bdef hn) ⟨x, hx, he⟩
    rwa [I₀.inj.2 y hy' x hx _ hi hp he] at hy
  exact fun h ↦ ZFSet.mem_sep.mpr ⟨hx, ZFSet.mem_inter.mpr
    ⟨Chart.Filters.table_entry N hf I₀.inj.1 hx h, hi⟩⟩

/-- Elements of the indexed set in the model are fixed by an isomorphism
that fixes the index graph. -/
theorem fixed (H : IsoPair V θ K L h) (hf : I₀.f ∈ K) (he : apply h I₀.f = I₀.f)
    (hx : x ∈ X) (hk : x ∈ K) : apply h x = x := by
  have hv := Chart.Filters.table_entry H.model₁ hf I₀.inj.1 hx hk
  have hi := apply_mem_codomain I₀.inj.1 hx
  have hs := H.fix hv (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In hi)
  have hg := CohenSymmetry.graph I₀.inj.1 hx
  have hp := (H.mem_iff (H.model₁.pair hk hv) hf).mp hg
  rw [H.map_pair hk hv, he, hs] at hp
  exact I₀.inj.2 _ (ZFSet.pair_mem_prod.mp (I₀.inj.1.1 hp)).1 _ hx _ hi hp hg

end Index

end TopologyByExample.Forcing.LevelSelection
