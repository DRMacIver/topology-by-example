import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.5.8. Let `P` be a subbase of a `T₁`-space `X`. Then `X` is a Tychonoff space if and
only if for every point `x` and every member `V` of `P` containing `x`, there is a continuous
`f : X → I` with `f x = 0` and `f = 1` off `V`. -/
theorem isTychonoff_iff_subbase_member_exists_continuous [T1Space X] {P : Set (Set X)}
    (hP : IsSubbase P) :
    IsTychonoff X ↔ ∀ x : X, ∀ V ∈ P, x ∈ V →
      ∃ f : X → unitInterval, Continuous f ∧ f x = 0 ∧ ∀ y ∈ Vᶜ, f y = 1 := by
  constructor
  · -- Necessity: `Vᶜ` is closed and does not contain `x`.
    intro hT x V hV hx
    have hVo : IsOpen V := hP.1 V hV
    exact hT.2 x Vᶜ hVo.isClosed_compl (fun h => h hx)
  · intro h
    refine ⟨inferInstance, fun x F hF hx => ?_⟩
    -- Finitely many members of `P` containing `x`: their maxima of the separating functions
    -- vanish at `x` and equal `1` at every point outside one of the members.
    have key : ∀ s : Finset (Set X), (∀ V ∈ s, V ∈ P ∧ x ∈ V) →
        ∃ g : X → unitInterval, Continuous g ∧ g x = 0 ∧
          ∀ y, (∃ V ∈ s, y ∉ V) → g y = 1 := by
      intro s
      induction s using Finset.induction_on with
      | empty =>
        exact fun _ => ⟨fun _ => 0, continuous_const, rfl, fun y ⟨V, hV, _⟩ => absurd hV (Finset.notMem_empty V)⟩
      | insert a s ha ih =>
        intro hs
        obtain ⟨ga, hga, hgax, hgay⟩ :=
          h x a (hs a (Finset.mem_insert_self a s)).1 (hs a (Finset.mem_insert_self a s)).2
        obtain ⟨gs, hgs, hgsx, hgsy⟩ := ih fun V hV => hs V (Finset.mem_insert_of_mem hV)
        refine ⟨fun y => max (ga y) (gs y), hga.max hgs, by simp [hgax, hgsx], ?_⟩
        rintro y ⟨V, hVs, hyV⟩
        rcases Finset.mem_insert.1 hVs with rfl | hVs'
        · have h1 : ga y = 1 := hgay y hyV
          show max (ga y) (gs y) = 1
          rw [h1]
          exact max_eq_left le_top
        · have h1 : gs y = 1 := hgsy y ⟨V, hVs', hyV⟩
          show max (ga y) (gs y) = 1
          rw [h1]
          exact max_eq_right le_top
    -- `F` is closed and `x ∉ F`, so `Fᶜ` is an open neighbourhood of `x`; by the base property
    -- it contains a finite intersection of members of `P` containing `x`.
    obtain ⟨W, hWB, hxW, hWU⟩ :=
      (isBase_iff_forall_isNbhd.1 hP.2).2 x Fᶜ ⟨hF.isOpen_compl, hx⟩
    obtain ⟨F', hF'ne, hF'P, rfl⟩ := hWB
    obtain ⟨g, hg, hgx, hgy⟩ := key F' fun V hV =>
      ⟨hF'P (Finset.mem_coe.2 hV), Set.mem_sInter.1 hxW V (Finset.mem_coe.2 hV)⟩
    refine ⟨g, hg, hgx, fun y hy => hgy y ?_⟩
    by_contra hcon
    push Not at hcon
    exact hWU (fun V hV => hcon V (Finset.mem_coe.1 hV)) hy

/-- Engelking 1.5.8. Let `X` be a `T₁`-space. Then `X` is a Tychonoff space if and only if for every
point `x` and every neighbourhood `V` of `x`, there is a continuous `f : X → I` with `f x = 0` and
`f = 1` off `V`. -/
theorem isTychonoff_iff_nbhd_exists_continuous [T1Space X] :
    IsTychonoff X ↔ ∀ (x : X) (V : Set X), IsNbhd x V →
      ∃ f : X → unitInterval, Continuous f ∧ f x = 0 ∧ ∀ y ∈ Vᶜ, f y = 1 := by
  -- The family of all open sets is a subbase, so this is the previous theorem for it.
  have hP : IsSubbase {U : Set X | IsOpen U} := by
    rw [isSubbase_iff]
    refine ⟨fun U hU => hU, ?_, ?_⟩
    · exact (TopologicalSpace.generateFrom_setOfPred_isOpen _).symm
    · exact eq_univ_of_forall fun x => mem_sUnion.2 ⟨univ, isOpen_univ, mem_univ x⟩
  exact (isTychonoff_iff_subbase_member_exists_continuous hP).trans
    ⟨fun h x V hV => h x V hV.1 hV.2, fun h x V hV hx => h x V ⟨hV, hx⟩⟩

end Engelking
