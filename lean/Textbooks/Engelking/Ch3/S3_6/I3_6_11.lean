import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_15
import Engelking.Ch3.S3_1.I3_1_22
import Engelking.Ch3.S3_5.I3_5_3
import Engelking.Ch3.S3_6.I3_6_1
open Set Topology
namespace Engelking

universe u

/-! Helpers. The cube `S → ULift I` is compact Hausdorff; `βD(m)` maps onto a cube of weight `|S|`
and of cardinality `2^|S|`, with `|S| = 2^m`. -/

/-- The point of the cube with coordinate `0` at `s` and coordinate `1` elsewhere. -/
private noncomputable def offPoint {S : Type u} (s : S) : S → ULift.{u} unitInterval := by
  classical
  exact fun t => ULift.up (if t = s then 0 else 1)

/-- The indicator-type point of the cube attached to a set `A` of coordinates. -/
private noncomputable def indicatorPoint {S : Type u} (A : Set S) : S → ULift.{u} unitInterval := by
  classical
  exact fun s => ULift.up (if s ∈ A then 0 else 1)

private theorem indicatorPoint_injective {S : Type u} :
    Function.Injective (indicatorPoint (S := S)) := by
  intro A A' h
  ext s
  have hs := congrArg ULift.down (congrFun h s)
  by_cases hA : s ∈ A <;> by_cases hA' : s ∈ A' <;>
    simp [indicatorPoint, hA, hA'] at hs ⊢

/-- The open set of cube points having some coordinate in `A` strictly below `1`. -/
private def lowSet {S : Type u} (A : Set S) : Set (S → ULift.{u} unitInterval) :=
  ⋃ s ∈ A, {x | (x s).down < 1}

private theorem isOpen_lowSet {S : Type u} (A : Set S) : IsOpen (lowSet A) :=
  isOpen_biUnion fun s _ =>
    isOpen_lt (by fun_prop : Continuous fun x : S → ULift.{u} unitInterval => (x s).down)
      continuous_const

private theorem offPoint_mem_lowSet {S : Type u} {s : S} {A : Set S} (hs : s ∈ A) :
    offPoint s ∈ lowSet A :=
  Set.mem_iUnion₂.2 ⟨s, hs, by simp [offPoint]⟩

/-- The point `offPoint s` lies in `lowSet {t}` only when `s = t`. -/
private theorem eq_of_offPoint_mem_lowSet_singleton {S : Type u} {s t : S}
    (h : offPoint s ∈ lowSet ({t} : Set S)) : s = t := by
  obtain ⟨r, hr, hlt⟩ := Set.mem_iUnion₂.1 h
  rw [Set.mem_singleton_iff] at hr
  subst hr
  by_contra hne
  have hne' : r ≠ s := fun h' => hne h'.symm
  simp [offPoint, hne'] at hlt

/-- The weight of the cube `S → I` is at least the cardinality of `S`: the base elements
`M s` around the points `offPoint s` (chosen inside `lowSet {s}`) are pairwise distinct. -/
private theorem mk_le_weight_cube {S : Type u} :
    Cardinal.mk S ≤ weight (S → ULift.{u} unitInterval) := by
  obtain ⟨B, hB, hBcard⟩ := exists_isBase_mk_eq_weight (X := S → ULift.{u} unitInterval)
  choose M hMB hzM hMsub using fun s : S =>
    (isBase_iff_forall_isNbhd.1 hB).2 (offPoint s) (lowSet {s})
      ⟨isOpen_lowSet _, offPoint_mem_lowSet (Set.mem_singleton s)⟩
  have hinj : Function.Injective (fun s : S => (⟨M s, hMB s⟩ : ↥B)) := by
    intro s t h
    have hMeq : M s = M t := congrArg Subtype.val h
    have h1 : offPoint s ∈ M t := by
      rw [← hMeq]
      exact hzM s
    exact eq_of_offPoint_mem_lowSet_singleton (hMsub t h1)
  calc Cardinal.mk S ≤ Cardinal.mk ↥B := Cardinal.mk_le_of_injective hinj
    _ = weight (S → ULift.{u} unitInterval) := hBcard

/-- The density of the discrete space `D(m)` is at most `m`. -/
private theorem density_discreteSpace_le (m : Cardinal.{u}) :
    density (DiscreteSpace m) ≤ m :=
  density_le_iff.2 ⟨univ, dense_univ, by rw [Cardinal.mk_univ, mk_discreteSpace]⟩

/-- A dense subset of a cube over an index set of size at most `2^m` with cardinality at most `m`. -/
private theorem exists_dense_cube (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) (S : Type u)
    (hS : Cardinal.mk S ≤ (2 : Cardinal.{u}) ^ m) :
    ∃ A : Set (S → ULift.{u} unitInterval), Dense A ∧ Cardinal.mk A ≤ m := by
  have hI : density (ULift.{u} unitInterval) ≤ Cardinal.aleph0 :=
    (Engelking.separable_iff (X := ULift.{u} unitInterval)).2 inferInstance
  have hI' : density (ULift.{u} unitInterval) ≤ m := hI.trans hm
  have hpi : density (S → ULift.{u} unitInterval) ≤ m :=
    density_pi_le_of_density_le (X := fun _ : S => ULift.{u} unitInterval) m hm (fun _ => hI') hS
  exact density_le_iff.1 hpi

/-- A continuous surjection of `βD(m)` onto a cube over an index set `S` with `|S| = 2^m`. -/
private theorem exists_surjective_betaCompactification (m : Cardinal.{u})
    (hm : Cardinal.aleph0 ≤ m) (hX : IsTychonoff (DiscreteSpace m)) :
    ∃ S : Type u, Cardinal.mk S = (2 : Cardinal.{u}) ^ m ∧
      ∃ F : (betaCompactification (DiscreteSpace m) hX).Y → (S → ULift.{u} unitInterval),
        Continuous F ∧ Function.Surjective F := by
  classical
  obtain ⟨S, hS⟩ : ∃ S : Type u, Cardinal.mk S = (2 : Cardinal.{u}) ^ m :=
    ⟨((2 : Cardinal.{u}) ^ m).out, Cardinal.mk_out _⟩
  refine ⟨S, hS, ?_⟩
  obtain ⟨A, hAd, hAc⟩ := exists_dense_cube m hm S hS.le
  -- a map from the discrete space onto `A`
  obtain ⟨g, hgrange⟩ : ∃ g : DiscreteSpace m → (S → ULift.{u} unitInterval),
      Set.range g = A := by
    have : Nonempty A := hAd.nonempty.to_subtype
    have hle : Cardinal.mk A ≤ Cardinal.mk (DiscreteSpace m) := by
      rw [mk_discreteSpace]; exact hAc
    obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
    refine ⟨fun d => ((Function.invFun e d : A) : S → ULift.{u} unitInterval), ?_⟩
    ext q
    constructor
    · rintro ⟨d, rfl⟩
      exact (Function.invFun e d).2
    · intro hq
      obtain ⟨d, hd⟩ := Function.invFun_surjective e.injective ⟨q, hq⟩
      exact ⟨d, congrArg Subtype.val hd⟩
  have hg : Continuous g := continuous_of_discreteTopology
  obtain ⟨F, hF, hFc⟩ := exists_continuous_extension_betaCompactification hX
    (isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩) g hg
  refine ⟨F, hF, ?_⟩
  have hclosed : IsClosed (Set.range F) := (isCompact_range hF).isClosed
  have hAsub : A ⊆ Set.range F := by
    intro a ha
    rw [← hgrange] at ha
    obtain ⟨d, rfl⟩ := ha
    exact ⟨(betaCompactification (DiscreteSpace m) hX).c d, hFc d⟩
  have hcl : closure A ⊆ Set.range F := closure_minimal hAsub hclosed
  have huniv : closure A = univ := hAd.closure_eq
  intro q
  have hq : q ∈ closure A := by rw [huniv]; exact mem_univ q
  obtain ⟨x, hx⟩ := hcl hq
  exact ⟨x, hx⟩

/-- Engelking 3.6.11 (cardinality). For an infinite cardinal `m`, the Čech–Stone compactification `βD(m)`
of the discrete space `D(m)` of cardinality `m` has cardinality `2^(2^m)`. -/
theorem mk_betaCompactification_discreteSpace (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    (hX : IsTychonoff (DiscreteSpace m)) :
    Cardinal.mk (betaCompactification (DiscreteSpace m) hX).Y =
      (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ m) := by
  obtain ⟨S, hS, F, hF, hFsurj⟩ := exists_surjective_betaCompactification m hm hX
  have hup : Cardinal.mk (betaCompactification (DiscreteSpace m) hX).Y ≤
      (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ m) :=
    (compactification_mk_le_exp_exp_density (DiscreteSpace m) (betaCompactification (DiscreteSpace m) hX)).trans
      (Cardinal.power_le_power_left two_ne_zero
        (Cardinal.power_le_power_left two_ne_zero (density_discreteSpace_le m)))
  have hQ : Cardinal.mk (S → ULift.{u} unitInterval) ≤
      Cardinal.mk (betaCompactification (DiscreteSpace m) hX).Y :=
    Cardinal.mk_le_of_surjective hFsurj
  have hset : Cardinal.mk (Set S) ≤ Cardinal.mk (S → ULift.{u} unitInterval) :=
    Cardinal.mk_le_of_injective indicatorPoint_injective
  rw [Cardinal.mk_set, hS] at hset
  exact le_antisymm hup (hset.trans hQ)

/-- Engelking 3.6.11 (weight). For an infinite cardinal `m`, the Čech–Stone compactification `βD(m)`
of the discrete space `D(m)` of cardinality `m` has weight `2^m`. -/
theorem weight_betaCompactification_discreteSpace (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    (hX : IsTychonoff (DiscreteSpace m)) :
    weight (betaCompactification (DiscreteSpace m) hX).Y = (2 : Cardinal.{u}) ^ m := by
  obtain ⟨S, hS, F, hF, hFsurj⟩ := exists_surjective_betaCompactification m hm hX
  have hup : weight (betaCompactification (DiscreteSpace m) hX).Y ≤ (2 : Cardinal.{u}) ^ m :=
    (compactification_weight_le_exp_density (DiscreteSpace m)
      (betaCompactification (DiscreteSpace m) hX)).trans
      (Cardinal.power_le_power_left two_ne_zero (density_discreteSpace_le m))
  have hQ : weight (S → ULift.{u} unitInterval) ≤
      weight (betaCompactification (DiscreteSpace m) hX).Y :=
    weight_le_weight_of_isCompactSpace_of_continuous_image
      (isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩) ⟨F, hF, hFsurj⟩
  have hlow : Cardinal.mk S ≤ weight (S → ULift.{u} unitInterval) := mk_le_weight_cube
  rw [hS] at hlow
  exact le_antisymm hup (hlow.trans hQ)

end Engelking
