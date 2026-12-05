import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_8
import Engelking.Ch1.S1_2.I1_2_6
import Engelking.Ch1.S1_2.I1_2_8
open Set Topology
namespace Engelking

universe u v

/-! Auxiliary facts. Multiplication by a non-zero real is a bijection with inverse multiplication
by its reciprocal. For each of the topologies below, both `x ↦ c x` and its reciprocal pull open
sets back to open sets, which is the whole content of the homeomorphism claims. -/

/-- A bijection `f` whose inverse `g` pulls open sets back to open sets is a homeomorphism. -/
private theorem isHomeomorphism_of_inverse {X : Type*} (t : TopologicalSpace X) (f g : X → X)
    (hgf : ∀ x, g (f x) = x) (hfg : ∀ y, f (g y) = y)
    (hf : ∀ U : Set X, IsOpen[t] U → IsOpen[t] (f ⁻¹' U))
    (hg : ∀ U : Set X, IsOpen[t] U → IsOpen[t] (g ⁻¹' U)) :
    @IsHomeomorphism X X t t f := by
  refine ⟨(@continuous_def X X t t f).2 hf, ⟨fun x y h => ?_, fun y => ⟨g y, hfg y⟩⟩, g, hgf,
    (@continuous_def X X t t g).2 hg⟩
  have := congrArg g h
  rwa [hgf, hgf] at this

/-- Multiplication by `a ≠ 0` is a homeomorphism for any topology closed under scaling. -/
private theorem isHomeomorphism_mul_of_scale (t : TopologicalSpace ℝ) {a : ℝ} (ha : a ≠ 0)
    (h : ∀ c : ℝ, c ≠ 0 → ∀ U : Set ℝ, IsOpen[t] U → IsOpen[t] ((fun x => c * x) ⁻¹' U)) :
    @IsHomeomorphism ℝ ℝ t t (fun x => a * x) :=
  isHomeomorphism_of_inverse t (fun x => a * x) (fun x => a⁻¹ * x)
    (fun x => inv_mul_cancel_left₀ ha x) (fun y => mul_inv_cancel_left₀ ha y)
    (h a ha) (h a⁻¹ (inv_ne_zero ha))

/-- The discrete topology is closed under scaling (all sets are open). -/
private theorem scale_discrete :
    ∀ c : ℝ, c ≠ 0 → ∀ U : Set ℝ, IsOpen[(⊥ : TopologicalSpace ℝ)] U →
      IsOpen[(⊥ : TopologicalSpace ℝ)] ((fun x => c * x) ⁻¹' U) :=
  fun _ _ _ _ => @isOpen_discrete ℝ ⊥ (discreteTopology_bot ℝ) _

/-- The natural topology is closed under scaling. -/
private theorem scale_natural :
    ∀ c : ℝ, c ≠ 0 → ∀ U : Set ℝ, IsOpen[(inferInstance : TopologicalSpace ℝ)] U →
      IsOpen[(inferInstance : TopologicalSpace ℝ)] ((fun x => c * x) ⁻¹' U) :=
  fun c _ _ hU => hU.preimage (continuous_const_mul c)

/-- The anti-discrete topology is closed under scaling: its open sets are `∅` and `ℝ`. -/
private theorem scale_antiDiscrete :
    ∀ c : ℝ, c ≠ 0 → ∀ U : Set ℝ, IsOpen[(⊤ : TopologicalSpace ℝ)] U →
      IsOpen[(⊤ : TopologicalSpace ℝ)] ((fun x => c * x) ⁻¹' U) := by
  intro c _ U hU
  rcases (TopologicalSpace.isOpen_top_iff U).1 hU with rfl | rfl
  · rw [preimage_empty]
    exact @isOpen_empty ℝ ⊤
  · rw [preimage_univ]
    exact @isOpen_univ ℝ ⊤

/-- The topology of Engelking 1.1.8 with base point `0` is closed under scaling by `c ≠ 0`. -/
private theorem scale_cofiniteAtZero :
    ∀ c : ℝ, c ≠ 0 → ∀ U : Set ℝ, IsOpen[cofiniteAtPoint (0 : ℝ)] U →
      IsOpen[cofiniteAtPoint (0 : ℝ)] ((fun x => c * x) ⁻¹' U) := by
  intro c hc U hU
  rw [isOpen_cofiniteAtPoint_iff] at hU ⊢
  rcases hU with h | h
  · left
    intro h0
    exact h (by simpa using h0)
  · right
    rw [← preimage_compl]
    exact h.preimage (mul_right_injective₀ hc).injOn

/-- The topology of Engelking 1.2.6: the open sets are `∅` and the complements of finite sets. -/
private theorem scale_finiteClosed :
    ∀ c : ℝ, c ≠ 0 → ∀ U : Set ℝ,
      IsOpen[topologyOfClosedSets (finiteClosedFamily ℝ)] U →
      IsOpen[topologyOfClosedSets (finiteClosedFamily ℝ)] ((fun x => c * x) ⁻¹' U) := by
  intro c hc U hU
  rcases (isOpen_topologyOfFiniteClosedFamily_iff U).1 hU with rfl | ⟨F, hF, rfl⟩
  · rw [preimage_empty]
    exact (isOpen_topologyOfFiniteClosedFamily_iff _).2 (Or.inl rfl)
  · refine (isOpen_topologyOfFiniteClosedFamily_iff _).2 (Or.inr ⟨(fun x => c * x) ⁻¹' F,
      hF.preimage (mul_right_injective₀ hc).injOn, ?_⟩)
    exact preimage_compl

/-- Open sets of the topology of Engelking 1.2.8 with base point `0`: `U = ℝ` or `0 ∉ U`. -/
private theorem isOpen_pointClosure_iff (U : Set ℝ) :
    IsOpen[topologyOfClosureOp (pointClosureOp (0 : ℝ))] U ↔ U = univ ∨ (0 : ℝ) ∉ U := by
  rw [(pointClosureOp_closureOpAxioms (0 : ℝ)).isOpen_topologyOfClosureOp_iff]
  constructor
  · intro h
    by_cases hne : Uᶜ = ∅
    · left
      exact compl_empty_iff.1 hne
    · right
      intro h0
      have h1 : (0 : ℝ) ∈ pointClosureOp (0 : ℝ) Uᶜ := by
        simp only [pointClosureOp, hne, ↓reduceIte]
        exact Or.inr rfl
      rw [h] at h1
      exact h1 h0
  · rintro (rfl | h0)
    · simp [pointClosureOp]
    · by_cases hne : Uᶜ = ∅
      · simp [pointClosureOp, hne]
      · simp only [pointClosureOp, hne, ↓reduceIte]
        exact union_eq_self_of_subset_right (singleton_subset_iff.2 h0)

/-- The topology of Engelking 1.2.8 with base point `0` is closed under scaling by `c ≠ 0`. -/
private theorem scale_pointClosure :
    ∀ c : ℝ, c ≠ 0 → ∀ U : Set ℝ, IsOpen[topologyOfClosureOp (pointClosureOp (0 : ℝ))] U →
      IsOpen[topologyOfClosureOp (pointClosureOp (0 : ℝ))] ((fun x => c * x) ⁻¹' U) := by
  intro c hc U hU
  rcases (isOpen_pointClosure_iff U).1 hU with rfl | h0
  · rw [preimage_univ]
    exact (isOpen_pointClosure_iff _).2 (Or.inl rfl)
  · refine (isOpen_pointClosure_iff _).2 (Or.inr ?_)
    intro h
    exact h0 (by simpa using h)

/-- A subset of the Sorgenfrey line is open once each of its points `x` has some `[x, q[`
inside it. -/
private theorem sorg_isOpen_of_forall' (U : Set SorgenfreyLine)
    (h : ∀ x ∈ U, ∃ q : ℚ, (show ℝ from x) < q ∧
      ∀ y : ℝ, (show ℝ from x) ≤ y → y < q → (show SorgenfreyLine from y) ∈ U) :
    IsOpen U := by
  rw [isOpen_sorgenfreyLine_iff]
  refine ⟨{S | S ∈ sorgenfreyBase ∧ S ⊆ (U : Set ℝ)}, fun S hS => hS.1, ?_⟩
  apply Set.Subset.antisymm
  · intro x hx
    obtain ⟨q, hxq, hsub⟩ := h x hx
    exact mem_sUnion.2 ⟨(Set.Ico (show ℝ from x : ℝ) (q : ℝ) : Set ℝ),
      ⟨⟨(show ℝ from x : ℝ), q, hxq, rfl⟩, fun y hy => hsub y hy.1 hy.2⟩, le_rfl, hxq⟩
  · apply sUnion_subset
    intro S hS
    exact hS.2

/-! Sorgenfrey line helpers. Open sets of the Sorgenfrey line contain a half-open interval
`[p, s)` around each of their points. -/

/-- In the Sorgenfrey line, an open set `U` containing `x` contains some `[p, s)` with
`p ≤ x < s`, `s` rational. -/
private theorem sorg_open_basic {U : Set SorgenfreyLine} (hU : IsOpen U) {x : ℝ}
    (hx : (show SorgenfreyLine from x) ∈ U) :
    ∃ p : ℝ, ∃ s : ℚ, p ≤ x ∧ x < (s : ℝ) ∧
      ∀ y : ℝ, p ≤ y → y < (s : ℝ) → (show SorgenfreyLine from y) ∈ U := by
  rw [isOpen_sorgenfreyLine_iff] at hU
  obtain ⟨A, hA, hUA⟩ := hU
  have hx' : x ∈ ⋃₀ A := by
    rw [← hUA]
    exact hx
  obtain ⟨S, hS, hxS⟩ := hx'
  obtain ⟨p, s, _, rfl⟩ := hA hS
  refine ⟨p, s, hxS.1, hxS.2, fun y hy1 hy2 => ?_⟩
  have hy : y ∈ ⋃₀ A := ⟨Ico p (s : ℝ), hS, ⟨hy1, hy2⟩⟩
  rw [← hUA] at hy
  exact hy

/-- Multiplication by a positive real maps Sorgenfrey-open sets to Sorgenfrey-open sets. -/
private theorem sorg_scale_pos {c : ℝ} (hc : 0 < c) (U : Set SorgenfreyLine) (hU : IsOpen U) :
    IsOpen (X := SorgenfreyLine) ((fun x : ℝ => c * x : SorgenfreyLine → SorgenfreyLine) ⁻¹' U) := by
  apply sorg_isOpen_of_forall'
  intro x hx
  obtain ⟨p, s, hpx, hxs, hsub⟩ := sorg_open_basic hU (x := c * (show ℝ from x)) hx
  have hx' : (show ℝ from x) < s / c := by
    rw [lt_div_iff₀ hc]
    linarith [mul_comm c (show ℝ from x)]
  obtain ⟨r, hxr, hrq⟩ := exists_rat_btwn hx'
  refine ⟨r, hxr, fun y hy1 hy2 => ?_⟩
  have hr' : (r : ℝ) * c < s := (lt_div_iff₀ hc).1 hrq
  have h2 : c * y < c * r := mul_lt_mul_of_pos_left hy2 hc
  have h3 : c * y < s := by linarith [mul_comm c (r : ℝ)]
  have h4 : p ≤ c * y := le_trans hpx (mul_le_mul_of_nonneg_left hy1 hc.le)
  exact hsub (c * y) h4 h3

/-- Engelking 1.4.19. The discrete topology on the reals: multiplication by a positive real is a
homeomorphism. -/
theorem isHomeomorphism_mul_discrete_of_pos {a : ℝ} (ha : 0 < a) :
    @IsHomeomorphism ℝ ℝ (⊥ : TopologicalSpace ℝ) (⊥ : TopologicalSpace ℝ) (fun x => a * x) :=
  isHomeomorphism_mul_of_scale ⊥ ha.ne' scale_discrete

/-- Engelking 1.4.19. The natural topology on the reals: multiplication by a positive real is a
homeomorphism. -/
theorem isHomeomorphism_mul_natural_of_pos {a : ℝ} (ha : 0 < a) :
    @IsHomeomorphism ℝ ℝ inferInstance inferInstance (fun x => a * x) :=
  isHomeomorphism_mul_of_scale inferInstance ha.ne' scale_natural

/-- Engelking 1.4.19. The topology of Engelking 1.1.8 with base point `0`: multiplication by a
positive real is a homeomorphism. -/
theorem isHomeomorphism_mul_cofiniteAtZero_of_pos {a : ℝ} (ha : 0 < a) :
    @IsHomeomorphism ℝ ℝ (cofiniteAtPoint (0 : ℝ)) (cofiniteAtPoint (0 : ℝ))
      (fun x => a * x) :=
  isHomeomorphism_mul_of_scale (cofiniteAtPoint (0 : ℝ)) ha.ne' scale_cofiniteAtZero

/-- Engelking 1.4.19. The Sorgenfrey line: multiplication by a positive real is a homeomorphism. -/
theorem isHomeomorphism_mul_sorgenfrey_of_pos {a : ℝ} (ha : 0 < a) :
    @IsHomeomorphism SorgenfreyLine SorgenfreyLine _ _
      (fun x : ℝ => a * x : SorgenfreyLine → SorgenfreyLine) :=
  isHomeomorphism_of_inverse _ (fun x : ℝ => a * x : SorgenfreyLine → SorgenfreyLine)
    (fun x : ℝ => a⁻¹ * x : SorgenfreyLine → SorgenfreyLine)
    (fun x => inv_mul_cancel_left₀ ha.ne' (show ℝ from x))
    (fun y => mul_inv_cancel_left₀ ha.ne' (show ℝ from y))
    (fun U hU => sorg_scale_pos ha U hU)
    (fun U hU => sorg_scale_pos (inv_pos.2 ha) U hU)

/-- Engelking 1.4.19. The topology of Engelking 1.2.6 (closed sets are the finite sets and the whole
line): multiplication by a positive real is a homeomorphism. -/
theorem isHomeomorphism_mul_finiteClosed_of_pos {a : ℝ} (ha : 0 < a) :
    @IsHomeomorphism ℝ ℝ (topologyOfClosedSets (finiteClosedFamily ℝ))
      (topologyOfClosedSets (finiteClosedFamily ℝ)) (fun x => a * x) :=
  isHomeomorphism_mul_of_scale _ ha.ne' scale_finiteClosed

/-- Engelking 1.4.19. The topology of Engelking 1.2.8 with base point `0` (closure `A ↦ A ∪ {0}`
for non-empty `A`): multiplication by a positive real is a homeomorphism. -/
theorem isHomeomorphism_mul_pointClosure_of_pos {a : ℝ} (ha : 0 < a) :
    @IsHomeomorphism ℝ ℝ (topologyOfClosureOp (pointClosureOp (0 : ℝ)))
      (topologyOfClosureOp (pointClosureOp (0 : ℝ))) (fun x => a * x) :=
  isHomeomorphism_mul_of_scale _ ha.ne' scale_pointClosure

/-- Engelking 1.4.19. The anti-discrete topology on the reals: multiplication by a positive real is
a homeomorphism. -/
theorem isHomeomorphism_mul_antiDiscrete_of_pos {a : ℝ} (ha : 0 < a) :
    @IsHomeomorphism ℝ ℝ (⊤ : TopologicalSpace ℝ) (⊤ : TopologicalSpace ℝ) (fun x => a * x) :=
  isHomeomorphism_mul_of_scale ⊤ ha.ne' scale_antiDiscrete

/-- Engelking 1.4.19. Multiplication by a negative real is not continuous on the Sorgenfrey line. -/
theorem not_continuous_mul_sorgenfrey_of_neg {a : ℝ} (ha : a < 0) :
    ¬ @Continuous SorgenfreyLine SorgenfreyLine _ _
      (fun x : ℝ => a * x : SorgenfreyLine → SorgenfreyLine) := by
  intro hc
  -- `[0, ∞)` is open in the Sorgenfrey line, but its preimage `(-∞, 0]` is not.
  let U : Set SorgenfreyLine := {p | (0 : ℝ) ≤ (show ℝ from p)}
  have hU : IsOpen U := by
    apply sorg_isOpen_of_forall'
    intro x hx
    obtain ⟨s, hs⟩ := exists_rat_gt (show ℝ from x)
    exact ⟨s, hs, fun y hy _ => le_trans hx hy⟩
  have hV : IsOpen (X := SorgenfreyLine) ((fun x : ℝ => a * x :
      SorgenfreyLine → SorgenfreyLine) ⁻¹' U) := hc.isOpen_preimage U hU
  have h0 : (show SorgenfreyLine from (0 : ℝ)) ∈ ((fun x : ℝ => a * x :
      SorgenfreyLine → SorgenfreyLine) ⁻¹' U) := by
    show (0 : ℝ) ≤ a * 0
    rw [mul_zero]
  obtain ⟨p, s, hp, hs0, hsub⟩ := sorg_open_basic hV h0
  have hspos : (0 : ℝ) < (s : ℝ) := lt_of_le_of_lt le_rfl hs0
  have hypos : (0 : ℝ) < (s : ℝ) / 2 := by linarith
  have hmem := hsub ((s : ℝ) / 2) (by linarith) (by linarith)
  have hneg : a * ((s : ℝ) / 2) < 0 := mul_neg_of_neg_of_pos ha hypos
  have hmem' : (0 : ℝ) ≤ a * ((s : ℝ) / 2) := hmem
  linarith

/-- Engelking 1.4.19. The discrete topology on the reals: multiplication by a negative real is a
homeomorphism. -/
theorem isHomeomorphism_mul_discrete_of_neg {a : ℝ} (ha : a < 0) :
    @IsHomeomorphism ℝ ℝ (⊥ : TopologicalSpace ℝ) (⊥ : TopologicalSpace ℝ) (fun x => a * x) :=
  isHomeomorphism_mul_of_scale ⊥ ha.ne scale_discrete

/-- Engelking 1.4.19. The natural topology on the reals: multiplication by a negative real is a
homeomorphism. -/
theorem isHomeomorphism_mul_natural_of_neg {a : ℝ} (ha : a < 0) :
    @IsHomeomorphism ℝ ℝ inferInstance inferInstance (fun x => a * x) :=
  isHomeomorphism_mul_of_scale inferInstance ha.ne scale_natural

/-- Engelking 1.4.19. The topology of Engelking 1.1.8 with base point `0`: multiplication by a
negative real is a homeomorphism. -/
theorem isHomeomorphism_mul_cofiniteAtZero_of_neg {a : ℝ} (ha : a < 0) :
    @IsHomeomorphism ℝ ℝ (cofiniteAtPoint (0 : ℝ)) (cofiniteAtPoint (0 : ℝ))
      (fun x => a * x) :=
  isHomeomorphism_mul_of_scale (cofiniteAtPoint (0 : ℝ)) ha.ne scale_cofiniteAtZero

/-- Engelking 1.4.19. The topology of Engelking 1.2.6: multiplication by a negative real is a
homeomorphism. -/
theorem isHomeomorphism_mul_finiteClosed_of_neg {a : ℝ} (ha : a < 0) :
    @IsHomeomorphism ℝ ℝ (topologyOfClosedSets (finiteClosedFamily ℝ))
      (topologyOfClosedSets (finiteClosedFamily ℝ)) (fun x => a * x) :=
  isHomeomorphism_mul_of_scale _ ha.ne scale_finiteClosed

/-- Engelking 1.4.19. The topology of Engelking 1.2.8 with base point `0`: multiplication by a
negative real is a homeomorphism. -/
theorem isHomeomorphism_mul_pointClosure_of_neg {a : ℝ} (ha : a < 0) :
    @IsHomeomorphism ℝ ℝ (topologyOfClosureOp (pointClosureOp (0 : ℝ)))
      (topologyOfClosureOp (pointClosureOp (0 : ℝ))) (fun x => a * x) :=
  isHomeomorphism_mul_of_scale _ ha.ne scale_pointClosure

/-- Engelking 1.4.19. The anti-discrete topology on the reals: multiplication by a negative real is
a homeomorphism. -/
theorem isHomeomorphism_mul_antiDiscrete_of_neg {a : ℝ} (ha : a < 0) :
    @IsHomeomorphism ℝ ℝ (⊤ : TopologicalSpace ℝ) (⊤ : TopologicalSpace ℝ) (fun x => a * x) :=
  isHomeomorphism_mul_of_scale ⊤ ha.ne scale_antiDiscrete

end Engelking
