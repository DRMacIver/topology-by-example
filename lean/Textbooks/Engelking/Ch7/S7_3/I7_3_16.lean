import Engelking.Glossary.Ch7
import Engelking.Ch4.S4_2.I4_2_4
import Engelking.Ch7.S7_1.I7_1_D_large_Ind_homeo
import Engelking.Ch7.S7_3.I7_3_4
import Engelking.Ch7.S7_3.I7_3_14
import Engelking.Ch7.S7_3.I7_3_15
open Set Topology
namespace Engelking

universe u

/-- Helper: `Ind` is always at least `-1`. -/
private theorem Ind_ge_neg_one_aux (X : Type u) [TopologicalSpace X] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind X := by
  unfold Ind levelValue
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    omega
  · exact le_top

/-- Helper: a nonempty space with `Ind ≤ 0` has `Ind = 0`. -/
private theorem Ind_eq_zero_of_nonempty_aux {X : Type u} [TopologicalSpace X] [Nonempty X]
    (h : Ind X ≤ ((0 : ℤ) : WithTop ℤ)) : Ind X = ((0 : ℤ) : WithTop ℤ) := by
  have hne : Ind X ≠ ((-1 : ℤ) : WithTop ℤ) := fun h1 =>
    ((Ind_eq_neg_one_iff X).1 h1).false (Classical.arbitrary X)
  have htop : Ind X ≠ ⊤ := fun ht => by
    rw [ht] at h
    exact absurd h (by simp)
  obtain ⟨k, hk⟩ := WithTop.ne_top_iff_exists.1 htop
  have h0 := Ind_ge_neg_one_aux X
  rw [← hk] at h h0 hne ⊢
  have hk1 : k ≤ 0 := by exact_mod_cast h
  have hk2 : -1 ≤ k := by exact_mod_cast h0
  have hk3 : k ≠ -1 := fun e => hne (by rw [e])
  have hk0 : k = 0 := by omega
  rw [hk0]

/-- Helper: `Ind` does not increase along an embedding into a metrizable space. -/
private theorem Ind_le_of_isEmbedding_aux {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hY : IsMetrizable Y) {f : X → Y} (hf : IsEmbedding f) : Ind X ≤ Ind Y := by
  have e : Ind X = Ind (Set.range f) :=
    Ind_eq_of_homeomorphic (homeomorphic_iff_nonempty.2 ⟨hf.toHomeomorph⟩)
  rw [e]
  exact Ind_subspace_le_Ind_of_isMetrizable hY (Set.range f)

/-- Helper: inserting a fixed point in coordinate `i` embeds a factor into the product. -/
private theorem isEmbedding_update_aux {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)]
    (p : ∀ j, X j) (i : ℕ) : IsEmbedding (fun x : X i => Function.update p i x) := by
  have hl : Function.LeftInverse (fun y : (∀ j, X j) => y i)
      (fun x : X i => Function.update p i x) := fun x => by simp
  exact Function.LeftInverse.isEmbedding hl (continuous_apply i)
    (continuous_const.update i continuous_id)

/-- Helper: an injection between discrete spaces is an embedding. -/
private theorem isEmbedding_of_injective_discrete_aux {A B : Type u} [TopologicalSpace A]
    [DiscreteTopology A] [Nonempty A] [TopologicalSpace B] [DiscreteTopology B] {f : A → B}
    (hf : Function.Injective f) : IsEmbedding f :=
  Function.LeftInverse.isEmbedding (Function.leftInverse_invFun hf)
    continuous_of_discreteTopology continuous_of_discreteTopology

/-- Helper: a Hausdorff space whose weight is below `ℵ₀` is finite. -/
private theorem finite_of_weight_lt_aleph0_aux {Y : Type u} [TopologicalSpace Y] [T2Space Y]
    (h : weight Y < Cardinal.aleph0) : Finite Y := by
  obtain ⟨B, hB, hBc⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hBfin : Finite B := Cardinal.lt_aleph0_iff_finite.1 (by rw [hBc]; exact h)
  have hinj : Function.Injective (fun y : Y => {U : B | y ∈ (U : Set Y)}) := by
    intro y y' hyy
    by_contra hne
    obtain ⟨V, W, hV, hW, hyV, hy'W, hdisj⟩ := t2_separation hne
    obtain ⟨A, hAB, hVA⟩ := hB.2 V hV ⟨y, hyV⟩
    have hyA : y ∈ ⋃₀ A := hVA ▸ hyV
    obtain ⟨U, hUA, hyU⟩ := Set.mem_sUnion.1 hyA
    have hUV : U ⊆ V := hVA ▸ Set.subset_sUnion_of_mem hUA
    have key := Set.ext_iff.1 hyy ⟨U, hAB hUA⟩
    have hy'U : y' ∈ U := key.1 hyU
    exact Set.disjoint_left.1 hdisj (hUV hy'U) hy'W
  exact Finite.of_injective _ hinj

/-- Helper: for `Ind Y = 0` metrizable of weight at most `m` (with `ℵ₀ ≤ m`), `Y` embeds in the
Baire space `B(m)`. -/
private theorem exists_embedding_baire_aux (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    {Y : Type u} [TopologicalSpace Y] (hY : IsMetrizable Y)
    (hInd : Ind Y = ((0 : ℤ) : WithTop ℤ)) (hw : weight Y ≤ m) (hne : Nonempty Y) :
    ∃ f : Y → BaireSpaceOfWeight m, IsEmbedding f := by
  have : TopologicalSpace.MetrizableSpace Y := isMetrizable_iff_metrizableSpace.1 hY
  by_cases hA : Cardinal.aleph0 ≤ weight Y
  · obtain ⟨_, hemb⟩ :=
      baireSpaceOfWeight_isUniversalFor_metrizable_Ind_zero_weight (weight Y) hA
    obtain ⟨g, hg⟩ := hemb Y ⟨hY, hInd, rfl⟩
    have hcard : Cardinal.mk (DiscreteSpace (weight Y)) ≤ Cardinal.mk (DiscreteSpace m) := by
      unfold DiscreteSpace
      rw [Cardinal.mk_out, Cardinal.mk_out]
      exact hw
    obtain ⟨ι⟩ := (Cardinal.le_def _ _).1 hcard
    have : Nonempty (DiscreteSpace (weight Y)) := by
      unfold DiscreteSpace
      exact Cardinal.mk_ne_zero_iff.1 (by rw [Cardinal.mk_out]; exact (Cardinal.aleph0_pos.trans_le hA).ne')
    have hιemb : IsEmbedding ι := isEmbedding_of_injective_discrete_aux ι.injective
    have hφ : IsEmbedding (Pi.map (fun _ : ℕ => ι)) := IsEmbedding.piMap (fun _ => hιemb)
    exact ⟨_, hφ.comp hg⟩
  · have hA' : weight Y < Cardinal.aleph0 := not_le.1 hA
    have : Finite Y := finite_of_weight_lt_aleph0_aux hA'
    have : DiscreteTopology Y := Finite.instDiscreteTopology
    have hcard : Cardinal.mk Y ≤ Cardinal.mk (DiscreteSpace m) := by
      unfold DiscreteSpace
      rw [Cardinal.mk_out]
      exact (Cardinal.mk_le_aleph0).trans hm
    obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hcard
    have : Nonempty Y := hne
    refine ⟨fun y (_ : ℕ) => e y, ?_⟩
    have hg : Continuous (fun s : BaireSpaceOfWeight m => Function.invFun e (s 0)) :=
      (continuous_of_discreteTopology : Continuous (Function.invFun e : DiscreteSpace m → Y)).comp
        (continuous_apply 0)
    have hleft : Function.LeftInverse (fun s : BaireSpaceOfWeight m => Function.invFun e (s 0))
        (fun y (_ : ℕ) => e y) := fun y => Function.leftInverse_invFun e.injective y
    exact Function.LeftInverse.isEmbedding hleft hg
      (continuous_pi fun _ => continuous_of_discreteTopology)

/-- Helper: a countable product of nonempty metrizable spaces is metrizable. This is Engelking 4.2.4
transported from an index type in `Type u` to `ℕ` via `ULift`. -/
private theorem isMetrizable_pi_nat_aux {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)]
    (hne : ∀ i, Nonempty (X i)) (hX : ∀ i, IsMetrizable (X i)) : IsMetrizable (∀ i, X i) := by
  have hY : IsMetrizable (∀ s : ULift.{u} ℕ, X s.down) :=
    (isMetrizable_pi_iff (X := fun s : ULift.{u} ℕ => X s.down) (fun s => hne s.down)).2
      ⟨fun s => hX s.down, Set.univ, Set.countable_univ, fun s hs => absurd (Set.mem_univ s) hs⟩
  have e : (∀ s : ULift.{u} ℕ, X s.down) ≃ₜ (∀ i : ℕ, X i) := Homeomorph.piCongrLeft Equiv.ulift
  have : TopologicalSpace.MetrizableSpace (∀ s : ULift.{u} ℕ, X s.down) :=
    isMetrizable_iff_metrizableSpace.1 hY
  exact isMetrizable_iff_metrizableSpace.2 e.symm.isEmbedding.metrizableSpace

/-- Engelking 7.3.16. A countable Cartesian product of metrizable spaces `X_i` (indexed by `ℕ`, standing for
`i = 1, 2, …`) has Brouwer-Čech dimension `Ind` equal to `0` if and only if each factor `X_i` has `Ind X_i = 0`. -/
theorem Ind_pi_eq_zero_iff_forall_Ind_eq_zero
    {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)] (hX : ∀ i, IsMetrizable (X i)) :
    Ind (∀ i, X i) = ((0 : ℤ) : WithTop ℤ) ↔
      ∀ i, Ind (X i) = ((0 : ℤ) : WithTop ℤ) := by
  constructor
  · intro h i
    have hne : Nonempty (∀ j, X j) := by
      by_contra hc
      rw [not_nonempty_iff] at hc
      have h1 := (Ind_eq_neg_one_iff _).2 hc
      rw [h] at h1
      norm_num at h1
    obtain ⟨p⟩ := hne
    have : Nonempty (X i) := ⟨p i⟩
    have hPi : IsMetrizable (∀ j, X j) := isMetrizable_pi_nat_aux (fun j => ⟨p j⟩) hX
    have hle := Ind_le_of_isEmbedding_aux hPi (isEmbedding_update_aux p i)
    rw [h] at hle
    exact Ind_eq_zero_of_nonempty_aux hle
  · intro h
    have hne' : ∀ i, Nonempty (X i) := fun i => by
      by_contra hc
      rw [not_nonempty_iff] at hc
      have h1 := (Ind_eq_neg_one_iff _).2 hc
      rw [h i] at h1
      norm_num at h1
    have hbdd : BddAbove (Set.range (fun i => weight (X i))) := Cardinal.bddAbove_of_small
    set m : Cardinal.{u} := Cardinal.aleph0 ⊔ ⨆ i, weight (X i) with hmdef
    have hm : Cardinal.aleph0 ≤ m := le_sup_left
    have hwm : ∀ i, weight (X i) ≤ m := fun i =>
      le_sup_of_le_right (le_ciSup (f := fun i => weight (X i)) hbdd i)
    have hemb : ∀ i, ∃ f : X i → BaireSpaceOfWeight m, IsEmbedding f := fun i =>
      exists_embedding_baire_aux m hm (hX i) (h i) (hwm i) (hne' i)
    choose f hf using hemb
    have hFemb : IsEmbedding (Pi.map f) := IsEmbedding.piMap hf
    have hBm : IsMetrizable (BaireSpaceOfWeight m) := isMetrizable_nat_pi_discreteSpace m hm
    have hDne : Nonempty (DiscreteSpace m) := Cardinal.mk_ne_zero_iff.1 (by
      unfold DiscreteSpace
      rw [Cardinal.mk_out]
      exact (Cardinal.aleph0_pos.trans_le hm).ne')
    have hBne : Nonempty (BaireSpaceOfWeight m) := ⟨fun _ => hDne.some⟩
    have hPiB : IsMetrizable (∀ _ : ℕ, BaireSpaceOfWeight m) :=
      isMetrizable_pi_nat_aux (fun _ => hBne) (fun _ => hBm)
    have hB0 : Ind (∀ _ : ℕ, BaireSpaceOfWeight m) = ((0 : ℤ) : WithTop ℤ) := by
      let e : (∀ _ : ℕ, BaireSpaceOfWeight m) ≃ₜ BaireSpaceOfWeight m :=
        Homeomorph.piCurry.symm.trans (Homeomorph.piCongrLeft (Y := fun _ : ℕ => DiscreteSpace m) Nat.pairEquiv)
      rw [Ind_eq_of_homeomorphic (homeomorphic_iff_nonempty.2 ⟨e⟩)]
      exact Ind_baireSpaceOfWeight_eq_zero m hm
    have hle : Ind (∀ j, X j) ≤ Ind (∀ _ : ℕ, BaireSpaceOfWeight m) :=
      Ind_le_of_isEmbedding_aux hPiB hFemb
    have : Nonempty (∀ j, X j) := ⟨fun j => (hne' j).some⟩
    exact Ind_eq_zero_of_nonempty_aux (hle.trans hB0.le)

end Engelking
