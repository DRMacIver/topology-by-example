import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_6.I2_6_11

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.6.12(i). If `O` is a proper topology on `Y^X` and `O'` is a coarser topology
(`O' ⊂ O`, i.e. `Finer O O'`), then `O'` is proper. -/
theorem isProperTopology_of_finer_of_isProperTopology {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    {O O' : TopologicalSpace C(X, Y)} (hOO' : Finer O O') (hO : IsProperTopology O) :
    IsProperTopology O' := by
  -- A map into `(Y^X, O')` is continuous as soon as it is continuous into the finer `O`,
  -- since every `O'`-open set is `O`-open.
  intro Z _ f
  have h := hO Z f
  exact continuous_def.2 fun U hU => continuous_def.1 h U (hOO' U hU)

/-- Engelking 2.6.12(ii). If `O` is an admissible topology on `Y^X` and `O'` is a finer topology
(`O ⊂ O'`, i.e. `Finer O' O`), then `O'` is admissible. -/
theorem isAdmissibleTopology_of_finer_of_isAdmissibleTopology {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    {O O' : TopologicalSpace C(X, Y)} (hOO' : Finer O' O) (hO : IsAdmissibleTopology O) :
    IsAdmissibleTopology O' := by
  -- A map continuous into the finer `O'` is continuous into `O`, since every `O`-open set
  -- is `O'`-open; then apply admissibility of `O`.
  intro Z _ g hg
  have h : @Continuous Z C(X, Y) _ O g :=
    continuous_def.2 fun U hU => continuous_def.1 hg U (hOO' U hU)
  exact hO Z g h

/-- Engelking 2.6.12(iii). If `O` is a proper topology on `Y^X` and `O'` is an admissible topology
on `Y^X`, then `O ⊂ O'`, i.e. `Finer O' O`. -/
theorem finer_of_isProperTopology_of_isAdmissibleTopology {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    {O O' : TopologicalSpace C(X, Y)} (hO : IsProperTopology O) (hO' : IsAdmissibleTopology O') :
    Finer O' O := by
  let _instC : TopologicalSpace C(X, Y) := O'
  -- Admissibility of `O'` applied to the identity gives continuity of the evaluation map
  -- on `(Y^X, O') × X`.
  have hev : Continuous (evaluationMap X Y) :=
    hO' C(X, Y) (fun z => z) continuous_id
  -- Properness of `O` applied to this evaluation map: its exponential is the identity of `Y^X`,
  -- which is therefore continuous from `O'` to `O`.
  let f : C(C(X, Y) × X, Y) := ⟨evaluationMap X Y, hev⟩
  have hc := hO C(X, Y) f
  have hid : (fun z : C(X, Y) => ContinuousMap.curry f z) = id :=
    funext fun z => ContinuousMap.ext fun x => rfl
  rw [hid] at hc
  intro U hU
  exact continuous_def.1 hc U hU

/-- Engelking 2.6.12(iv). On `Y^X` there is at most one acceptable topology: any two acceptable
topologies coincide. This follows from (iii) applied in both directions. -/
theorem eq_of_isAcceptableTopology {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    {O O' : TopologicalSpace C(X, Y)} (hO : IsAcceptableTopology O)
    (hO' : IsAcceptableTopology O') :
    O = O' := by
  have h1 : Finer O' O :=
    finer_of_isProperTopology_of_isAdmissibleTopology hO.1 hO'.2
  have h2 : Finer O O' :=
    finer_of_isProperTopology_of_isAdmissibleTopology hO'.1 hO.2
  exact le_antisymm (finer_iff_le.1 h2) (finer_iff_le.1 h1)

end Engelking
