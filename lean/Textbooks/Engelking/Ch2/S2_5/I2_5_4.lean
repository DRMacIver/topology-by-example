import Engelking.Glossary.Ch2
open Set Topology

namespace Engelking

universe u

-- LOCAL DEF: the index set of a family `F` of subsets of `X`, directed by reverse inclusion.
-- An index is a member `M` of `F` (stored as an element of `(Set X)ᵒᵈ`), and `M ≤ L` in this preorder
-- means `L ⊆ M`, so a bonding map `π^M_L : M → L` goes from the smaller set to the larger one.
/-- Engelking 2.5.4. Auxiliary index set for a family of subspaces: the members of `F`, preordered so that
a smaller subspace is the larger index. -/
abbrev SubspaceIdx {X : Type u} (F : Set (Set X)) : Type u :=
  {M : (Set X)ᵒᵈ // OrderDual.ofDual M ∈ F}

-- LOCAL DEF: the family of all open sets containing `A` whose complement is finite.
/-- Engelking 2.5.4. Auxiliary family: the open subsets of `X` that contain `A` and have finite complement. -/
def openFiniteCoSets {X : Type u} [TopologicalSpace X] (A : Set X) : Set (Set X) :=
  {U | IsOpen U ∧ A ⊆ U ∧ Set.Finite Uᶜ}

section

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 2.5.4. The embedding `π^M_L : M → L` of a subspace `M` in a subspace `L` (for `M ⊆ L`) is
continuous. -/
theorem subspaceInclusion_continuous {M L : Set X} (h : M ⊆ L) : Continuous (Set.inclusion h) := by
  exact continuous_inclusion h

/-- Engelking 2.5.4. The embedding `π^M_L : M → L` is a topological embedding, that is, a homeomorphism
of `M` onto its image in `L`. -/
theorem subspaceInclusion_isEmbedding {M L : Set X} (h : M ⊆ L) : IsEmbedding (Set.inclusion h) := by
  exact Topology.IsEmbedding.inclusion h

omit [TopologicalSpace X] in
/-- Engelking 2.5.4. The embeddings compose: for `M ⊆ L ⊆ N`, `π^L_N ∘ π^M_L = π^M_N`. -/
theorem subspaceInclusion_comp {M L N : Set X} (hML : M ⊆ L) (hLN : L ⊆ N) :
    Set.inclusion hLN ∘ Set.inclusion hML = Set.inclusion (hML.trans hLN) := by
  exact funext fun _ => rfl

omit [TopologicalSpace X] in
/-- Engelking 2.5.4. The embedding of a subspace `M` in itself is the identity. -/
theorem subspaceInclusion_self (M : Set X) : Set.inclusion (Subset.refl M) = id := by
  exact funext fun _ => rfl

/-- Engelking 2.5.4. The family of open sets containing `A` with finite complement is directed by `⊃`:
for `L₁, L₂` in the family there is `M` in the family with `M ⊆ L₁ ∩ L₂`. -/
theorem openFiniteCoSets_directed (A : Set X) :
    ∀ L₁ ∈ openFiniteCoSets A, ∀ L₂ ∈ openFiniteCoSets A,
      ∃ M ∈ openFiniteCoSets A, M ⊆ L₁ ∩ L₂ := by
  have mem_iff : ∀ U, U ∈ openFiniteCoSets A ↔ IsOpen U ∧ A ⊆ U ∧ Set.Finite Uᶜ := fun U => Iff.rfl
  intro L₁ h₁ L₂ h₂
  obtain ⟨o₁, s₁, f₁⟩ := (mem_iff L₁).1 h₁
  obtain ⟨o₂, s₂, f₂⟩ := (mem_iff L₂).1 h₂
  refine ⟨L₁ ∩ L₂, (mem_iff _).2 ⟨o₁.inter o₂, Set.subset_inter s₁ s₂, ?_⟩, Set.Subset.rfl⟩
  rw [compl_inter]
  exact f₁.union f₂

/-- Engelking 2.5.4. Every member of the family of open sets containing `A` with finite complement is an
open set, so the subspaces in the inverse system are open subspaces of `X`. -/
theorem isOpen_of_mem_openFiniteCoSets (A : Set X) :
    ∀ U ∈ openFiniteCoSets A, IsOpen U := by
  intro U hU
  exact hU.1

/-- Engelking 2.5.4. For a `T₁`-space `X` and a subset `A`, the intersection of the family of open sets
containing `A` with finite complement is `A` itself. -/
theorem sInter_openFiniteCoSets_eq [T1Space X] (A : Set X) :
    ⋂₀ openFiniteCoSets A = A := by
  ext y
  constructor
  · intro hy
    by_contra hyA
    have hsub : A ⊆ ({y}ᶜ : Set X) := fun z hz hzy =>
      hyA ((Set.mem_singleton_iff.1 hzy) ▸ hz)
    have hU : ({y}ᶜ : Set X) ∈ openFiniteCoSets A :=
      ⟨isOpen_compl_singleton, hsub, by rw [compl_compl]; exact Set.finite_singleton y⟩
    exact (Set.mem_sInter.1 hy _ hU) (Set.mem_singleton y)
  · intro hy
    exact Set.mem_sInter.2 fun U hU => hU.2.1 hy

/-- Engelking 2.5.4. Let `Σ` be a nonempty family of subspaces of `X` directed by `⊃`, and let `S` be an
inverse system over `Σ` whose bonding maps are the embeddings `M ⊆ L`. Then `lim S` is homeomorphic to the
subspace `⋂Σ` of `X`. (The bonding maps of `S` are total in Lean, so they are required to agree with the
embeddings only on comparable pairs, where the book's system is defined; nonemptiness of `Σ` is the
book's standing assumption.) -/
theorem nonempty_homeomorph_limit_sInter (F : Set (Set X)) (hF : F.Nonempty)
    (S : InverseSystem (SubspaceIdx F) (fun M => ↥(OrderDual.ofDual M.1)))
    (hS : ∀ σ ρ : SubspaceIdx F, ρ ≤ σ → ∀ x : ↥(OrderDual.ofDual σ.1),
      (S.bond σ ρ x).1 = x.1) :
    Nonempty (S.Limit ≃ₜ ↥(⋂₀ F)) := by
  obtain ⟨F₀, hF₀⟩ := hF
  let σ₀ : SubspaceIdx F := ⟨OrderDual.toDual F₀, hF₀⟩
  -- Along a thread, the underlying points of all coordinates agree.
  have hval : ∀ (x : S.Limit) (σ τ : SubspaceIdx F), σ ≤ τ → (x.1 σ).1 = (x.1 τ).1 := by
    intro x σ τ h
    rw [← x.2 τ σ h]
    exact hS τ σ h (x.1 τ)
  have hindep : ∀ (x : S.Limit) (σ : SubspaceIdx F), (x.1 σ).1 = (x.1 σ₀).1 := by
    intro x σ
    obtain ⟨τ, h₁, h₂⟩ := S.directed σ σ₀
    rw [hval x σ τ h₁, hval x σ₀ τ h₂]
  have hmem : ∀ x : S.Limit, (x.1 σ₀).1 ∈ ⋂₀ F := by
    intro x
    rw [Set.mem_sInter]
    intro t ht
    rw [← hindep x ⟨OrderDual.toDual t, ht⟩]
    exact (x.1 ⟨OrderDual.toDual t, ht⟩).2
  have hmemσ : ∀ (v : ↥(⋂₀ F)) (σ : SubspaceIdx F), v.1 ∈ OrderDual.ofDual σ.1 :=
    fun v σ => Set.mem_sInter.1 v.2 _ σ.2
  have hthread : ∀ v : ↥(⋂₀ F),
      S.IsThread (fun σ => (⟨v.1, hmemσ v σ⟩ : ↥(OrderDual.ofDual σ.1))) := by
    intro v σ ρ h
    exact Subtype.ext (hS σ ρ h _)
  let f : S.Limit → ↥(⋂₀ F) := fun x => ⟨(x.1 σ₀).1, hmem x⟩
  let g : ↥(⋂₀ F) → S.Limit := fun v =>
    ⟨fun σ => ⟨v.1, hmemσ v σ⟩, hthread v⟩
  refine ⟨{ toFun := f, invFun := g, left_inv := ?_, right_inv := ?_,
            continuous_toFun := ?_, continuous_invFun := ?_ }⟩
  · intro x
    apply Subtype.ext
    funext σ
    exact Subtype.ext (hindep x σ).symm
  · intro v
    exact Subtype.ext rfl
  · exact Continuous.subtype_mk (continuous_subtype_val.comp (S.continuous_limProj σ₀)) (hmem)
  · exact Continuous.subtype_mk (p := S.IsThread)
      (continuous_pi fun σ => Continuous.subtype_mk continuous_subtype_val (fun v => hmemσ v σ))
      hthread

/-- Engelking 2.5.4. Every subspace `A` of a `T₁`-space `X` is homeomorphic to the limit of an inverse
system of open subspaces of `X` indexed by the family of open sets containing `A` with finite complement,
whose bonding maps are the embeddings. -/
theorem nonempty_homeomorph_limit_of_t1 [T1Space X] (A : Set X)
    (S : InverseSystem (SubspaceIdx (openFiniteCoSets A)) (fun M => ↥(OrderDual.ofDual M.1)))
    (hS : ∀ σ ρ : SubspaceIdx (openFiniteCoSets A), ρ ≤ σ → ∀ x : ↥(OrderDual.ofDual σ.1),
      (S.bond σ ρ x).1 = x.1) :
    Nonempty (S.Limit ≃ₜ ↥A) := by
  have hF : (openFiniteCoSets A).Nonempty := by
    refine ⟨Set.univ, ?_⟩
    show IsOpen Set.univ ∧ A ⊆ Set.univ ∧ Set.Finite (Set.univ : Set X)ᶜ
    exact ⟨isOpen_univ, Set.subset_univ A, by simp⟩
  obtain ⟨e⟩ := nonempty_homeomorph_limit_sInter (openFiniteCoSets A) hF S hS
  exact ⟨e.trans (Homeomorph.setCongr (sInter_openFiniteCoSets_eq A))⟩

/-- Engelking 2.5.4. Existence part of the representation claim: a nonempty subspace `A` of a `T₁`-space `X`
is the limit of an inverse system `S` over the family of open sets containing `A` with finite complement,
whose bonding maps agree with the embeddings `M ⊆ L` on comparable pairs. The book's bonds are partial
(defined only for `M ⊆ L`), while `InverseSystem` has total bonds; filling the incomparable pairs needs a
point of `A`, hence the hypothesis `A.Nonempty`. The empty case is not formalized here; see the report on
this item. -/
theorem exists_inverseSystem_limit_homeomorph [T1Space X] (A : Set X) (hA : A.Nonempty) :
    ∃ S : InverseSystem (SubspaceIdx (openFiniteCoSets A)) (fun M => ↥(OrderDual.ofDual M.1)),
      (∀ σ ρ : SubspaceIdx (openFiniteCoSets A), ρ ≤ σ → ∀ x : ↥(OrderDual.ofDual σ.1),
        (S.bond σ ρ x).1 = x.1) ∧
      Nonempty (S.Limit ≃ₜ ↥A) := by
  classical
  obtain ⟨a, ha⟩ := hA
  have mem_iff : ∀ U, U ∈ openFiniteCoSets A ↔ IsOpen U ∧ A ⊆ U ∧ Set.Finite Uᶜ := fun U => Iff.rfl
  have hsupp : ∀ ρ : SubspaceIdx (openFiniteCoSets A), A ⊆ OrderDual.ofDual ρ.1 :=
    fun ρ => ((mem_iff _).1 ρ.2).2.1
  have hle : ∀ σ ρ : SubspaceIdx (openFiniteCoSets A), ρ ≤ σ →
      OrderDual.ofDual σ.1 ⊆ OrderDual.ofDual ρ.1 := fun σ ρ h => h
  obtain ⟨S, hS⟩ : ∃ S : InverseSystem (SubspaceIdx (openFiniteCoSets A))
      (fun M => ↥(OrderDual.ofDual M.1)),
      ∀ σ ρ : SubspaceIdx (openFiniteCoSets A), ρ ≤ σ → ∀ x : ↥(OrderDual.ofDual σ.1),
        (S.bond σ ρ x).1 = x.1 := by
    refine ⟨{ bond := fun σ ρ x =>
                if h : x.1 ∈ OrderDual.ofDual ρ.1 then ⟨x.1, h⟩ else ⟨a, hsupp ρ ha⟩,
              continuous_bond := ?_, bond_comp := ?_, bond_self := ?_, directed := ?_ }, ?_⟩
    · intro σ ρ h
      refine Continuous.congr (continuous_subtype_val.subtype_mk fun x => hle σ ρ h x.2) fun x => ?_
      exact (dite_eq_left (hle σ ρ h x.2)).symm
    · intro σ ρ τ hτρ hρσ
      funext x
      apply Subtype.ext
      have h1 : x.1 ∈ OrderDual.ofDual ρ.1 := hle σ ρ hρσ x.2
      have h2 : x.1 ∈ OrderDual.ofDual τ.1 := hle ρ τ hτρ h1
      simp [h1, h2, Function.comp_apply]
    · intro σ
      funext x
      exact dite_eq_left x.2
    · intro σ ρ
      obtain ⟨M, hM, hsub⟩ := openFiniteCoSets_directed A (OrderDual.ofDual σ.1) σ.2
        (OrderDual.ofDual ρ.1) ρ.2
      refine ⟨⟨OrderDual.toDual M, hM⟩, ?_, ?_⟩
      · exact hsub.trans Set.inter_subset_left
      · exact hsub.trans Set.inter_subset_right
    · intro σ ρ h x
      exact congrArg Subtype.val (dite_eq_left (hle σ ρ h x.2))
  exact ⟨S, hS, nonempty_homeomorph_limit_of_t1 A S hS⟩

end

end Engelking
