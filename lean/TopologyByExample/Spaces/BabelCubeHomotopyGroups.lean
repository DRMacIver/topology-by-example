/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BabelCubeHomotopy
public import TopologyByExample.Spaces.BabelCubeSelfSimilar
public import TopologyByExample.Theorems.HomotopyGroupProduct
public import TopologyByExample.Theorems.HomotopyGroupInseparable
public import TopologyByExample.Theorems.HomotopyGroupBasePoint
public import TopologyByExample.Theorems.FundamentalGroupTransfer
public import TopologyByExample.Slices.FiniteT0.FundamentalGroup
public import TopologyByExample.Slices.FiniteT0.HomotopyGroups

/-!
# Homotopy groups of the connected Babel cube

In every degree `n + 1`, the homotopy group of the connected Babel cube is the product of the
homotopy groups of its factors, and the fundamental group is a product of fundamental groups of
finite spaces.

* `homotopyGroupMulEquiv`: `π_{n+1}` of the cube is the product of the `π_{n+1}` of the factors;
* `iInf_homotopyImage_eq_bot`, `exists_trivialOnSubgroup_le_homotopyImage`,
  `exists_directFactor_le_homotopyImage`: the images of the homotopy groups of the neighbourhoods
  of a point meet in the trivial group, and each contains the elements trivial on some finite
  set of coordinates;
* `exists_homotopyGroup_mulEquiv_realization`: the homotopy group of each factor is that of a
  connected finite order complex, and `infinite_setOf_homotopyGroup_mulEquiv_realization` and
  `infinite_setOf_exists_homotopyGroup_mulEquiv_realization` show that every connected finite
  order complex occurs for infinitely many factors, at the given point for some point of the
  complex, and at some point of the factor for any given point of the complex;
  `infinite_setOf_homotopyGroup_mulEquiv_realization_at` gives the version at the given point of
  the complex;
* `genLoop_homotopic_of_specializes`, `nonempty_homotopyGroup_prod_chain_mulEquiv`: generalized
  loops whose values specialise pointwise are homotopic, so the product with a chain does not
  change the homotopy groups;
* `isFinitelyPresented_fundamentalGroup_factor`: the factor groups of the fundamental group are
  finitely presented;
* `infinite_setOf_fundamentalGroup_mulEquiv`: the fundamental group of a finite path-connected
  space occurs as the fundamental group of infinitely many factors;
* `nonempty_fundamentalGroup_mulEquiv_pi_prod`: given a system of representatives `G j` of the
  groups realised as fundamental groups of finite path-connected spaces, the fundamental group
  of the connected Babel cube is `∏_{(j, n) : J × ℕ} G j`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function unitInterval CategoryTheory

namespace TopologyByExample

namespace ConnectedBabelCube

open BabelCube

/-! ### Homotopy groups of products -/

section Product

/-- Instance search does not find the product group structure on the homotopy groups of the
factors by itself. -/
local instance (n : ℕ) (x : ConnectedBabelCube) :
    Group (∀ i : ConnectedIndex, HomotopyGroup.Pi (n + 1) (Factor i.val) (x i)) :=
  @Pi.group _ _ fun _ ↦ HomotopyGroup.group (Fin (n + 1))

/-- In degree `n + 1`, the homotopy group of the connected Babel cube is the product of the
homotopy groups of the factors. -/
def homotopyGroupMulEquiv (n : ℕ) (x : ConnectedBabelCube) :
    HomotopyGroup.Pi (n + 1) ConnectedBabelCube x ≃*
      ∀ i : ConnectedIndex, HomotopyGroup.Pi (n + 1) (Factor i.val) (x i) :=
  homotopyGroupPiMulEquiv (Z := fun i : ConnectedIndex ↦ Factor i.val) n x

/-- In degree `n + 1`, the homotopy group of the connected Babel cube at any point is isomorphic
to the product of the homotopy groups of the factors. -/
theorem nonempty_homotopyGroup_mulEquiv (n : ℕ) (x : ConnectedBabelCube) :
    Nonempty (HomotopyGroup.Pi (n + 1) ConnectedBabelCube x ≃*
      ∀ i : ConnectedIndex, HomotopyGroup.Pi (n + 1) (Factor i.val) (x i)) :=
  ⟨homotopyGroupMulEquiv n x⟩

/-- In the connected Babel cube, the images of the homotopy groups of the open neighbourhoods
of a point have trivial intersection, in every degree `n + 1`. -/
theorem iInf_homotopyImage_eq_bot (n : ℕ) (x : ConnectedBabelCube) :
    ⨅ (U : Set ConnectedBabelCube) (hU : IsOpen U ∧ x ∈ U),
      homotopyImage (Fin (n + 1)) (X := ConnectedBabelCube) U x hU.2 = ⊥ :=
  TopologyByExample.iInf_homotopyImage_eq_bot (N := Fin (n + 1))
    (Z := fun i : ConnectedIndex ↦ Factor i.val) x

/-- In the connected Babel cube, the image of the homotopy group of any neighbourhood `U` of a
point contains the elements trivial on some finite set of coordinates, in every degree
`n + 1`. -/
theorem exists_trivialOnSubgroup_le_homotopyImage (n : ℕ) {U : Set ConnectedBabelCube}
    {x : ConnectedBabelCube} (hU : U ∈ 𝓝 x) :
    ∃ E : Finset ConnectedIndex,
      trivialOnSubgroup (Fin (n + 1)) (Z := fun i : ConnectedIndex ↦ Factor i.val) x E ≤
        homotopyImage (Fin (n + 1)) (X := ConnectedBabelCube) U x (mem_of_mem_nhds hU) :=
  TopologyByExample.exists_trivialOnSubgroup_le_homotopyImage
    (N := Fin (n + 1)) (Z := fun i : ConnectedIndex ↦ Factor i.val) hU

/-- In the connected Babel cube, the image of the homotopy group `π_{n+1}` of any neighbourhood
`U` of a point contains the subgroup of elements trivial on some finite set `E` of coordinates,
and that subgroup is isomorphic to the product of the homotopy groups of the factors outside
`E`. -/
theorem exists_directFactor_le_homotopyImage (n : ℕ) {U : Set ConnectedBabelCube}
    {x : ConnectedBabelCube} (hU : U ∈ 𝓝 x) :
    ∃ E : Finset ConnectedIndex,
      trivialOnSubgroup (Fin (n + 1)) (Z := fun i : ConnectedIndex ↦ Factor i.val) x E ≤
        homotopyImage (Fin (n + 1)) (X := ConnectedBabelCube) U x (mem_of_mem_nhds hU) ∧
      Nonempty (trivialOnSubgroup (Fin (n + 1)) (Z := fun i : ConnectedIndex ↦ Factor i.val)
          x E ≃*
        ∀ i : {i // i ∉ (E : Set ConnectedIndex)},
          HomotopyGroup.Pi (n + 1) (Factor i.val.val) (x i.val)) := by
  classical
  obtain ⟨E, hE⟩ := exists_trivialOnSubgroup_le_homotopyImage n hU
  exact ⟨E, hE, ⟨trivialOnSubgroupMulEquiv (Fin (n + 1))
    (Z := fun i : ConnectedIndex ↦ Factor i.val) x E⟩⟩


end Product

/-! ### Homotopy groups and finite order complexes -/

section Realization

/-- The homotopy group `π_{n+1}` of each factor of the connected Babel cube is isomorphic to the
homotopy group of the order complex of a finite partial order whose upper set topology is
connected. -/
theorem exists_homotopyGroup_mulEquiv_realization (x : ConnectedBabelCube) (i : ConnectedIndex)
    (n : ℕ) :
    ∃ (α : Type) (_ : PartialOrder α) (_ : Fintype α), ConnectedSpace (WithUpperSet α) ∧
      ∃ w : McCord.Realization α, Nonempty (HomotopyGroup.Pi (n + 1) (Factor i.val) (x i) ≃*
        HomotopyGroup.Pi (n + 1) (McCord.Realization α) w) := by
  have : ConnectedSpace (Factor i.val) := i.property
  exact exists_homotopyGroup_mulEquiv_realization_of_connectedSpace (Factor i.val) (x i) n

/-- Two generalized loops are homotopic relative to the boundary if each value of the second
specialises to the corresponding value of the first: the homotopy is the first loop at time `0`
and the second loop afterwards. -/
theorem genLoop_homotopic_of_specializes {N X : Type*} [TopologicalSpace X] {x : X}
    {p q : GenLoop N X x} (h : ∀ t, q t ⤳ p t) : GenLoop.Homotopic p q := by
  classical
  refine ⟨{ toFun := fun s ↦ if s.1 = 0 then p s.2 else q s.2
            continuous_toFun := ?_
            map_zero_left := fun t ↦ by simp
            map_one_left := fun t ↦ by simp
            prop' := fun τ t ht ↦ ?_ }⟩
  · rw [continuous_def]
    intro W hW
    have hC : IsClosed ({s : I × (N → I) | s.1 = 0} ∩ (fun s ↦ p s.2) ⁻¹' Wᶜ) :=
      (isClosed_singleton.preimage continuous_fst).inter
        (hW.isClosed_compl.preimage (p.val.continuous.comp continuous_snd))
    convert ((hW.preimage q.val.continuous).preimage continuous_snd).inter hC.isOpen_compl
      using 1
    ext s
    simp only [mem_preimage, mem_inter_iff, mem_compl_iff, mem_ofPred_eq, not_and, not_not]
    split_ifs with hs
    · exact ⟨fun hp ↦ ⟨(h s.2).mem_open hW hp, fun _ ↦ hp⟩, fun hp ↦ hp.2 hs⟩
    · exact ⟨fun hq ↦ ⟨hq, fun h0 ↦ absurd h0 hs⟩, fun hq ↦ hq.1⟩
  · change (if τ = 0 then p t else q t) = p t
    split_ifs
    · rfl
    · exact (q.property t ht).trans (p.property t ht).symm

/-- If every point of `Z` specialises to `z`, the projection `Y × Z → Y` induces a bijection of
homotopy sets at `(y, z)`. -/
theorem homotopyGroupMap_fst_bijective_of_specializes {N Y Z : Type*} [TopologicalSpace Y]
    [TopologicalSpace Z] (y : Y) {z : Z} (hz : ∀ z', z' ⤳ z) :
    Bijective (homotopyGroupMap (N := N) (ContinuousMap.fst : C(Y × Z, Y)) (y, z)) := by
  let g : C(Y, Y × Z) := ⟨fun y' ↦ (y', z), by fun_prop⟩
  have hx : g (ContinuousMap.fst (y, z)) = (y, z) := rfl
  have hgf : ∀ w : Y × Z, w ⤳ g (ContinuousMap.fst w) := fun w ↦
    (specializes_rfl (x := w.1)).prod (hz w.2)
  refine ⟨fun a b hab ↦ ?_, fun b ↦ ?_⟩
  · induction a using Quotient.inductionOn with | h p => ?_
    induction b using Quotient.inductionOn with | h q => ?_
    have hab' : (⟦genLoopMap ContinuousMap.fst (y, z) p⟧ : HomotopyGroup N Y y) =
        ⟦genLoopMap ContinuousMap.fst (y, z) q⟧ := hab
    have h : GenLoop.Homotopic (genLoopMap ContinuousMap.fst (y, z) p)
        (genLoopMap ContinuousMap.fst (y, z) q) := Quotient.exact hab'
    have h' : GenLoop.Homotopic (genLoopMapOfEq g hx (genLoopMap ContinuousMap.fst (y, z) p))
        (genLoopMapOfEq g hx (genLoopMap ContinuousMap.fst (y, z) q)) :=
      ContinuousMap.HomotopicRel.comp_continuousMap h g
    exact Quotient.sound <|
      ((genLoop_homotopic_of_specializes fun t ↦ hgf (p t)).symm.trans h').trans
        (genLoop_homotopic_of_specializes fun t ↦ hgf (q t))
  · induction b using Quotient.inductionOn with | h q => ?_
    exact ⟨⟦genLoopMapOfEq g hx q⟧, congrArg (fun r ↦ (⟦r⟧ : HomotopyGroup N Y y))
      (GenLoop.ext _ _ fun t ↦ rfl)⟩

/-- The product with a chain does not change the homotopy groups. -/
theorem nonempty_homotopyGroup_prod_chain_mulEquiv {Y : Type*} [TopologicalSpace Y] (n m : ℕ)
    (y : Y) (c : Chain m) :
    Nonempty (HomotopyGroup.Pi (n + 1) (Y × Chain m) (y, c) ≃* HomotopyGroup.Pi (n + 1) Y y) := by
  obtain ⟨E⟩ := nonempty_homotopyGroup_mulEquiv_of_joined
    ((Joined.refl y).prod (PathConnectedSpace.joined c ⊥)) n
  exact ⟨E.trans (MulEquiv.ofBijective (homotopyGroupMapHom ContinuousMap.fst (y, ⊥))
    (homotopyGroupMap_fst_bijective_of_specializes y specializes_bot_chain))⟩

/-- For a connected finite order space `α`, the connected factors homeomorphic to the products
of `α` with the chains form an infinite set; so does every set of connected classes containing
them. -/
private theorem infinite_of_homeomorph_prod_chain (α : Type) [PartialOrder α] [Finite α]
    [ConnectedSpace (WithUpperSet α)] {p : ConnectedIndex → Prop}
    (hp : ∀ m i, Nonempty (WithUpperSet α × Chain m ≃ₜ Factor i.val) → p i) :
    {i | p i}.Infinite := by
  have : Finite (WithUpperSet α) := inferInstanceAs (Finite α)
  choose idx hidx using fun m ↦ exists_homeomorph (WithUpperSet α × Chain m)
  refine Set.infinite_of_injective_forall_mem (f := idx) (fun m k h ↦ ?_)
    fun m ↦ hp m _ (hidx m)
  have h₁ := Nat.card_congr (hidx m).some.toEquiv
  have h₂ := Nat.card_congr (hidx k).some.toEquiv
  rw [h] at h₁
  rw [Nat.card_prod, card_chain] at h₁ h₂
  have hpos : 0 < Nat.card (WithUpperSet α) := Nat.card_pos
  have := Nat.eq_of_mul_eq_mul_left hpos (h₁.trans h₂.symm)
  omega

/-- For every finite partial order `α` whose upper set topology is connected and every point `x`
of the connected Babel cube, there are infinitely many connected classes `i` for which
`π_{n+1}(Factor i, x i)` is isomorphic to `π_{n+1}` of the order complex of `α` at some point. -/
theorem infinite_setOf_homotopyGroup_mulEquiv_realization (x : ConnectedBabelCube) (n : ℕ)
    (α : Type) [PartialOrder α] [Fintype α] [ConnectedSpace (WithUpperSet α)] :
    {i : ConnectedIndex | ∃ w : McCord.Realization α,
      Nonempty (HomotopyGroup.Pi (n + 1) (Factor i.val) (x i) ≃*
        HomotopyGroup.Pi (n + 1) (McCord.Realization α) w)}.Infinite := by
  refine infinite_of_homeomorph_prod_chain α fun m i ⟨e⟩ ↦ ?_
  let y := e.symm (x i)
  obtain ⟨E⟩ := nonempty_homotopyGroup_prod_chain_mulEquiv n m y.1 y.2
  exact exists_realization_of_withUpperSet n y.1
    (((homotopyGroupMulEquivOfHomeomorph e.symm (x i)).trans E))

/-- For every finite partial order `α` whose upper set topology is connected and every point `w`
of its order complex, there are infinitely many connected classes `i` such that
`π_{n+1}(Factor i, y)` is isomorphic to `π_{n+1}(|α|, w)` for some point `y` of `Factor i`. -/
theorem infinite_setOf_exists_homotopyGroup_mulEquiv_realization (n : ℕ) (α : Type)
    [PartialOrder α] [Fintype α] [ConnectedSpace (WithUpperSet α)] (w : McCord.Realization α) :
    {i : ConnectedIndex | ∃ y : Factor i.val,
      Nonempty (HomotopyGroup.Pi (n + 1) (Factor i.val) y ≃*
        HomotopyGroup.Pi (n + 1) (McCord.Realization α) w)}.Infinite := by
  refine infinite_of_homeomorph_prod_chain α fun m i ⟨e⟩ ↦ ?_
  obtain ⟨E⟩ := nonempty_homotopyGroup_prod_chain_mulEquiv n m
    (McCord.Realization.comparison w) (⊥ : Chain m)
  exact ⟨e (McCord.Realization.comparison w, ⊥),
    ⟨(homotopyGroupMulEquivOfHomeomorph e _).symm.trans
      (E.trans (McCord.Realization.homotopyGroupMulEquiv n w).symm)⟩⟩


end Realization

/-! ### Change of base point -/

section BasePoint

/-- For every finite partial order `α` whose upper set topology is connected, every point `w` of
its order complex and every point `x` of the connected Babel cube, there are infinitely many
connected classes `i` for which `π_{n+1}(Factor i, x i)` is isomorphic to `π_{n+1}(|α|, w)`. -/
theorem infinite_setOf_homotopyGroup_mulEquiv_realization_at (x : ConnectedBabelCube) (n : ℕ)
    (α : Type) [PartialOrder α] [Fintype α] [ConnectedSpace (WithUpperSet α)]
    (w : McCord.Realization α) :
    {i : ConnectedIndex | Nonempty (HomotopyGroup.Pi (n + 1) (Factor i.val) (x i) ≃*
      HomotopyGroup.Pi (n + 1) (McCord.Realization α) w)}.Infinite := by
  have := McCord.Realization.pathConnectedSpace α
  refine (infinite_setOf_homotopyGroup_mulEquiv_realization x n α).mono ?_
  rintro i ⟨w', ⟨E⟩⟩
  obtain ⟨E'⟩ := nonempty_homotopyGroup_mulEquiv_of_pathConnectedSpace w' w n
  exact ⟨E.trans E'⟩


end BasePoint

/-! ### Fundamental groups -/

section Fundamental

/-- The fundamental groups of the factors of the connected Babel cube are finitely presented. -/
theorem isFinitelyPresented_fundamentalGroup_factor (x : ConnectedBabelCube)
    (i : ConnectedIndex) : Group.IsFinitelyPresented (FundamentalGroup (Factor i.val) (x i)) :=
  isFinitelyPresented_fundamentalGroup _ _

/-- The fundamental group of a finite path-connected space `X` is the fundamental group of
infinitely many factors of the connected Babel cube: those of the classes of the spaces
`X × Chain n`. -/
theorem infinite_setOf_fundamentalGroup_mulEquiv (x : ConnectedBabelCube) (X : Type*)
    [TopologicalSpace X] [T0Space X] [Finite X] [PathConnectedSpace X] (x₀ : X) :
    {i : ConnectedIndex |
      Nonempty (FundamentalGroup (Factor i.val) (x i) ≃* FundamentalGroup X x₀)}.Infinite := by
  let p : Index → Prop := fun i ↦ ∃ h : ConnectedSpace (Factor i),
    Nonempty (FundamentalGroup (Factor i) (x ⟨i, h⟩) ≃* FundamentalGroup X x₀)
  have hinj : Function.Injective fun n ↦ Nat.card (X × Chain n) := fun m n hmn ↦ by
    simp only [Nat.card_prod, card_chain] at hmn
    have := Nat.eq_of_mul_eq_mul_left (Nat.card_pos (α := X)) hmn
    omega
  have hp : {i | p i}.Infinite := infinite_of_card (Y := fun n ↦ X × Chain n) hinj
    fun n i ⟨e⟩ ↦ ⟨connectedSpace_of_homeomorph e,
      ⟨(fundamentalGroupMulEquivOfHomeomorph e.symm _).trans
        (nonempty_fundamentalGroup_prod_mulEquiv _ x₀).some⟩⟩
  refine Set.Infinite.of_image Subtype.val (hp.mono ?_)
  rintro i ⟨h, hne⟩
  exact ⟨⟨i, h⟩, hne, rfl⟩

/-- A group realised as the fundamental group of a finite path-connected T₀ space is the
fundamental group of infinitely many factors of the connected Babel cube. -/
theorem infinite_setOf_fundamentalGroup_mulEquiv_of_exists (x : ConnectedBabelCube) (G : Type*)
    [Group G] (hG : ∃ (X : Type) (_ : TopologicalSpace X) (_ : Finite X) (_ : T0Space X)
      (_ : PathConnectedSpace X) (x₀ : X), Nonempty (FundamentalGroup X x₀ ≃* G)) :
    {i : ConnectedIndex | Nonempty (FundamentalGroup (Factor i.val) (x i) ≃* G)}.Infinite := by
  obtain ⟨X, _, _, _, _, x₀, ⟨e⟩⟩ := hG
  refine (infinite_setOf_fundamentalGroup_mulEquiv x X x₀).mono ?_
  rintro i ⟨f⟩
  exact ⟨f.trans e⟩

/-- Every finitely presented group is the fundamental group of infinitely many factors of the
connected Babel cube. -/
theorem infinite_setOf_fundamentalGroup_mulEquiv_of_isFinitelyPresented
    (x : ConnectedBabelCube) (G : Type) [Group G] [Group.IsFinitelyPresented G] :
    {i : ConnectedIndex | Nonempty (FundamentalGroup (Factor i.val) (x i) ≃* G)}.Infinite := by
  obtain ⟨X, _, _, _, _, x₀, he⟩ := exists_finite_fundamentalGroup G
  exact infinite_setOf_fundamentalGroup_mulEquiv_of_exists x G
    ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, x₀, he⟩

/-- **Normal form of the fundamental group of the connected Babel cube.** Let `G j` be pairwise
non-isomorphic groups such that the fundamental group of every factor is isomorphic to some
`G j`, and each `G j` is the fundamental group of a finite path-connected T₀ space. Then the
fundamental group of the connected Babel cube is `∏_{(j, n) : J × ℕ} G j`. -/
theorem nonempty_fundamentalGroup_mulEquiv_pi_prod (x : ConnectedBabelCube) {J : Type}
    (G : J → Type) [∀ j, Group (G j)] (huniq : ∀ j j', Nonempty (G j ≃* G j') → j = j')
    (hex : ∀ i : ConnectedIndex, ∃ j, Nonempty (FundamentalGroup (Factor i.val) (x i) ≃* G j))
    (hreal : ∀ j, ∃ (X : Type) (_ : TopologicalSpace X) (_ : Finite X) (_ : T0Space X)
      (_ : PathConnectedSpace X) (x₀ : X), Nonempty (FundamentalGroup X x₀ ≃* G j)) :
    Nonempty (FundamentalGroup ConnectedBabelCube x ≃* ∀ p : J × ℕ, G p.1) := by
  obtain ⟨e⟩ := nonempty_mulEquiv_pi_prod G huniq
    (fun i : ConnectedIndex ↦ FundamentalGroup (Factor i.val) (x i)) hex
    fun j ↦ infinite_setOf_fundamentalGroup_mulEquiv_of_exists x (G j) (hreal j)
  exact ⟨(fundamentalGroupMulEquiv x).trans e⟩

/-- **Normal form of the fundamental group of the connected Babel cube**, for a system of
representatives `G j` of the isomorphism classes of finitely presented groups: the fundamental
group of the connected Babel cube is
`∏_{(j, n) : J × ℕ} G j`. -/
theorem nonempty_fundamentalGroup_mulEquiv_pi_prod_of_isFinitelyPresented
    (x : ConnectedBabelCube) {J : Type} (G : J → Type) [∀ j, Group (G j)]
    [∀ j, Group.IsFinitelyPresented (G j)] (huniq : ∀ j j', Nonempty (G j ≃* G j') → j = j')
    (hall : ∀ (H : Type) [Group H] [Group.IsFinitelyPresented H], ∃ j, Nonempty (H ≃* G j)) :
    Nonempty (FundamentalGroup ConnectedBabelCube x ≃* ∀ p : J × ℕ, G p.1) := by
  refine nonempty_fundamentalGroup_mulEquiv_pi_prod x G huniq (fun i ↦ ?_) fun j ↦ ?_
  · have := isFinitelyPresented_fundamentalGroup_factor x i
    exact hall _
  · obtain ⟨X, _, _, _, _, x₀, he⟩ := exists_finite_fundamentalGroup (G j)
    exact ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, x₀, he⟩


end Fundamental

end ConnectedBabelCube

end TopologyByExample
