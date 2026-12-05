import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_5.I2_5_13
import Engelking.Ch2.S2_5.I2_5_14
import Engelking.Ch3.S3_7.I3_7_9
open Set Topology Filter
namespace Engelking

universe u v

/-- Engelking 3.7.13. If all bonding mappings `S.bond σ ρ` (for `ρ ≤ σ`) of an inverse system `S` are
perfect, then every projection `S.limProj σ` of the limit of `S` onto `X σ` is a perfect mapping. -/
theorem isPerfectMapping_limProj_of_bond_perfect {Idx : Type v} [Preorder Idx]
    {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X)
    (hbond : ∀ σ ρ : Idx, ρ ≤ σ → IsPerfectMapping (S.bond σ ρ)) :
    ∀ σ : Idx, IsPerfectMapping (S.limProj σ) := by
  intro σ
  -- every factor is Hausdorff, being the domain of a perfect bonding map
  have hT2 : ∀ τ, T2Space (X τ) := fun τ => (hbond τ τ le_rfl).t2Space
  refine isPerfectMapping_iff_isProperMap.mpr
    ⟨inferInstance, isProperMap_iff_ultrafilter.mpr ⟨InverseSystem.continuous_limProj S σ, ?_⟩⟩
  intro 𝒰 a ha
  -- for each `w ≥ σ`, the coordinate `w` of the ultrafilter converges to a point over `a`
  have hlim : ∀ w : {w : Idx // σ ≤ w}, ∃ y : X w.1,
      S.bond w.1 σ y = a ∧ Tendsto (fun p : S.Limit => p.1 w.1) (𝒰 : Filter S.Limit) (nhds y) := by
    rintro ⟨w, hw⟩
    have hPM : IsProperMap (S.bond w σ) := (isPerfectMapping_iff_isProperMap.mp (hbond w σ hw)).2
    have hT : Tendsto (S.bond w σ)
        (↑(Ultrafilter.map (fun p : S.Limit => p.1 w) 𝒰) : Filter (X w)) (nhds a) := by
      rw [Ultrafilter.coe_map, Filter.tendsto_map'_iff]
      have h5 : (S.bond w σ ∘ fun p : S.Limit => p.1 w) = fun p => p.1 σ :=
        funext fun p => p.2 w σ hw
      rw [h5]
      exact ha
    obtain ⟨y, hy, hle⟩ := hPM.ultrafilter_le_nhds_of_tendsto hT
    exact ⟨y, hy, by rw [Filter.Tendsto, ← Ultrafilter.coe_map]; exact hle⟩
  choose yy hyy using hlim
  -- the limit points are compatible along bonds
  have lemA : ∀ (v u : Idx) (hv : σ ≤ v) (hu : σ ≤ u), v ≤ u →
      yy ⟨v, hv⟩ = S.bond u v (yy ⟨u, hu⟩) := by
    intro v u hv hu hvu
    have := (hbond v σ hv).t2Space
    have h1 := (hyy ⟨v, hv⟩).2
    have h3 := Filter.Tendsto.comp ((S.continuous_bond u v hvu).tendsto _) (hyy ⟨u, hu⟩).2
    have h4 : (S.bond u v ∘ fun p : S.Limit => p.1 u) = fun p => p.1 v :=
      funext fun p => p.2 u v hvu
    rw [h4] at h3
    exact tendsto_nhds_unique h1 h3
  have hcs : ∀ τ : Idx, ∃ w : Idx, σ ≤ w ∧ τ ≤ w := fun τ => S.directed σ τ
  choose c hc1 hc2 using hcs
  -- the thread `z`, read off from the limit points
  obtain ⟨z, hz⟩ : ∃ z : ∀ τ, X τ, ∀ (τ w : Idx) (hw : σ ≤ w), τ ≤ w →
      z τ = S.bond w τ (yy ⟨w, hw⟩) := by
    refine ⟨fun τ => S.bond (c τ) τ (yy ⟨c τ, hc1 τ⟩), ?_⟩
    intro τ w hw hτw
    obtain ⟨v, hv1, hv2⟩ := S.directed (c τ) w
    have hσv : σ ≤ v := (hc1 τ).trans hv1
    have e1 : S.bond (c τ) τ (S.bond v (c τ) (yy ⟨v, hσv⟩)) = S.bond v τ (yy ⟨v, hσv⟩) :=
      congrFun (S.bond_comp v (c τ) τ (hc2 τ) hv1) _
    have e2 : S.bond v τ (yy ⟨v, hσv⟩) = S.bond w τ (S.bond v w (yy ⟨v, hσv⟩)) :=
      (congrFun (S.bond_comp v w τ hτw hv2) _).symm
    have e3 : yy ⟨w, hw⟩ = S.bond v w (yy ⟨v, hσv⟩) := lemA w v hw hσv hv2
    show S.bond (c τ) τ (yy ⟨c τ, hc1 τ⟩) = S.bond w τ (yy ⟨w, hw⟩)
    rw [lemA (c τ) v (hc1 τ) hσv hv1, e1, e2, ← e3]
  have hthr : S.IsThread z := by
    intro τ ρ hρτ
    obtain ⟨v, hv1, hv2⟩ := S.directed σ τ
    obtain ⟨w, hw1, hw2⟩ := S.directed v ρ
    have hσw : σ ≤ w := hv1.trans hw1
    rw [hz τ w hσw (hv2.trans hw1), hz ρ w hσw hw2]
    exact congrFun (S.bond_comp w τ ρ hρτ (hv2.trans hw1)) _
  -- every coordinate of `𝒰` converges to the corresponding coordinate of `z`
  have hcoord : ∀ τ : Idx, Tendsto (fun p : S.Limit => p.1 τ) (𝒰 : Filter S.Limit) (nhds (z τ)) := by
    intro τ
    obtain ⟨w, hw1, hw2⟩ := S.directed σ τ
    rw [hz τ w hw1 hw2]
    have h3 := Filter.Tendsto.comp ((S.continuous_bond w τ hw2).tendsto _) (hyy ⟨w, hw1⟩).2
    have h4 : (S.bond w τ ∘ fun p : S.Limit => p.1 w) = fun p => p.1 τ :=
      funext fun p => p.2 w τ hw2
    rw [h4] at h3
    exact h3
  refine ⟨⟨z, hthr⟩, ?_, ?_⟩
  · show z σ = a
    rw [hz σ σ le_rfl le_rfl]
    exact (hyy ⟨σ, le_rfl⟩).1
  · show Tendsto id (𝒰 : Filter S.Limit) (nhds ⟨z, hthr⟩)
    exact tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr hcoord)

end Engelking
