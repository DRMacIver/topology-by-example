import Engelking.Glossary.Ch4
import Engelking.Ch1.S1_5.I1_5_20
import Engelking.Ch4.S4_1.I4_1_14
import Engelking.Ch4.S4_4.I4_4_7
import Engelking.Ch4.S4_4.I4_4_13
open Set Topology
namespace Engelking

universe u

/-- Membership in a ball about a set, unfolded. -/
private theorem mem_ballAbout_iff' {X : Type u} (ρ : X → X → ℝ) (A : Set X) (r : ℝ) (x : X) :
    x ∈ ballAbout ρ A r ↔ ∃ a ∈ A, ρ a x < r := by
  simp only [ballAbout, openBall, mem_iUnion, exists_prop]
  rfl

/-- The `r`-neighbourhood `U_r(y) = B(f⁻¹(y), r)` of the fibre over `y`. -/
private def fibreBall {X Y : Type u} (ρ : X → X → ℝ) (f : X → Y) (r : ℝ) (y : Y) : Set X :=
  ballAbout ρ (f ⁻¹' {y}) r

/-- `W_r(y) = {z : f⁻¹(z) ⊆ U_r(y)}`, the set of points whose whole fibre lies in `U_r(y)`. -/
private def fibreStar {X Y : Type u} (ρ : X → X → ℝ) (f : X → Y) (r : ℝ) (y : Y) : Set Y :=
  {z | f ⁻¹' {z} ⊆ fibreBall ρ f r y}

private theorem mem_fibreBall {X Y : Type u} (ρ : X → X → ℝ) (f : X → Y) (r : ℝ) (y : Y) (x : X) :
    x ∈ fibreBall ρ f r y ↔ ∃ a ∈ f ⁻¹' {y}, ρ a x < r :=
  mem_ballAbout_iff' ρ _ r x

private theorem fibreBall_mono {X Y : Type u} (ρ : X → X → ℝ) (f : X → Y) {r s : ℝ} (h : r ≤ s)
    (y : Y) : fibreBall ρ f r y ⊆ fibreBall ρ f s y := by
  intro x hx
  obtain ⟨a, ha, hax⟩ := (mem_fibreBall ρ f r y x).1 hx
  exact (mem_fibreBall ρ f s y x).2 ⟨a, ha, lt_of_lt_of_le hax h⟩

private theorem fibreStar_mono {X Y : Type u} (ρ : X → X → ℝ) (f : X → Y) {r s : ℝ} (h : r ≤ s)
    (z : Y) : fibreStar ρ f r z ⊆ fibreStar ρ f s z :=
  fun _ ht _ hx => fibreBall_mono ρ f h _ (ht hx)

private theorem mem_fibreStar_self {X Y : Type u} (ρ : X → X → ℝ) (f : X → Y)
    (hself : ∀ x, ρ x x = 0) {r : ℝ} (hr : 0 < r) (y : Y) : y ∈ fibreStar ρ f r y := by
  intro x hx
  exact (mem_fibreBall ρ f r y x).2 ⟨x, hx, by rw [hself x]; exact hr⟩

private theorem isOpen_fibreBall {X Y : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ)
    (f : X → Y) (r : ℝ) (y : Y) : @IsOpen X (metricTopology ρ) (fibreBall ρ f r y) := by
  rw [isOpen_metricTopology_iff]
  intro x hx
  obtain ⟨a, ha, hax⟩ := (mem_fibreBall ρ f r y x).1 hx
  refine ⟨r - ρ a x, by linarith, fun x' hx' => ?_⟩
  exact (mem_fibreBall ρ f r y x').2 ⟨a, ha, lt_of_le_of_lt (hρ.2.2.2 a x x') (by linarith)⟩

/-- Preimages of open sets under a closed mapping: the set of points whose fibre lies in an open
set `U` is open. -/
private theorem isOpen_fibreStar {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (ρ : X → X → ℝ) (f : X → Y) (hcl : IsClosedMapping f) (r : ℝ) (y : Y)
    (hU : IsOpen (fibreBall ρ f r y)) : IsOpen (fibreStar ρ f r y) := by
  have heq : fibreStar ρ f r y = (f '' (fibreBall ρ f r y)ᶜ)ᶜ := by
    ext z
    constructor
    · intro h hz
      obtain ⟨x, hxU, hfx⟩ := hz
      exact hxU (h (show x ∈ f ⁻¹' {z} from hfx))
    · intro h x hx
      by_contra hxU
      exact h ⟨x, hxU, hx⟩
  rw [heq]
  exact (hcl.2 _ hU.isClosed_compl).isOpen_compl

/-- Engelking 4.4.15. Explicit form of the invariance of metrizability under perfect mappings:
if `f : X → Y` is a perfect mapping of a metrizable space `X` onto a space `Y`, then `Y` is
metrizable. -/
theorem isMetrizable_of_isPerfectMapping {X : Type u} {Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) (hf : IsPerfectMapping f)
    (honto : Function.Surjective f) (hX : IsMetrizable X) :
    IsMetrizable Y := by
  -- Fix a metric `ρ` on `X` inducing its topology.
  obtain ⟨ρ, hρ, hτ⟩ := id hX
  subst hτ
  let : TopologicalSpace X := metricTopology ρ
  have hρ1 : IsPseudometric ρ := hρ.1
  have hcont : Continuous f := hf.2.1.1
  have hcl : IsClosedMapping f := hf.2.1
  -- `X` is normal, hence so is `Y` (1.5.20), hence `Y` is regular.
  have hXn : IsNormalSpace X := by
    have : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
    exact isNormalSpace_iff_t4Space.2 inferInstance
  have hYn : IsNormalSpace Y := isNormalSpace_of_isClosedMapping_surjective X Y f hcl honto hXn
  have hYr : IsRegularSpace Y := by
    have : T4Space Y := isNormalSpace_iff_t4Space.1 hYn
    exact isRegularSpace_iff_t3Space.2 inferInstance
  -- (8) The sets `W_{1/(n+1)}(y)` form a neighbourhood base at each point.
  have hstep8 : ∀ (y : Y) (G : Set Y), IsOpen G → y ∈ G →
      ∃ r > 0, fibreStar ρ f r y ⊆ G := by
    intro y G hG hyG
    have hA : IsCompact (f ⁻¹' {y}) := hf.2.2 y
    have hUo : IsOpen (f ⁻¹' G) := hG.preimage hcont
    have hsub : f ⁻¹' {y} ⊆ f ⁻¹' G := by
      intro x hx
      have hfx : f x = y := hx
      show f x ∈ G
      rw [hfx]
      exact hyG
    obtain ⟨r, hr, hrG⟩ :=
      exists_pos_ballAbout_subset_of_isCompact_of_isOpen ρ hρ (f ⁻¹' {y}) (f ⁻¹' G) hA hUo hsub
    refine ⟨r, hr, fun z hz => ?_⟩
    obtain ⟨x, hx⟩ := honto z
    have hxz : x ∈ f ⁻¹' {z} := hx
    have hxG : x ∈ f ⁻¹' G := hrG (hz hxz)
    have hfxG : f x ∈ G := hxG
    rw [hx] at hfxG
    exact hfxG
  have hstep8' : ∀ (y : Y) (G : Set Y), IsOpen G → y ∈ G →
      ∃ n : ℕ, fibreStar ρ f (1 / ((n : ℝ) + 1)) y ⊆ G := by
    intro y G hG hyG
    obtain ⟨r, hr, hrG⟩ := hstep8 y G hG hyG
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
    exact ⟨n, (fibreStar_mono ρ f hn.le y).trans hrG⟩
  -- (9) For each `W_r(y)` there is `δ` such that every `W_δ(z)` containing `y` lies in `W_r(y)`.
  have hstep9 : ∀ (y : Y) (r : ℝ), 0 < r →
      ∃ δ > 0, ∀ z : Y, y ∈ fibreStar ρ f δ z → fibreStar ρ f δ z ⊆ fibreStar ρ f r y := by
    intro y r hr
    have hopen : IsOpen (f ⁻¹' fibreStar ρ f (r / 2) y) :=
      (isOpen_fibreStar ρ f hcl (r / 2) y (isOpen_fibreBall ρ hρ1 f (r / 2) y)).preimage hcont
    have hA : f ⁻¹' {y} ⊆ f ⁻¹' fibreStar ρ f (r / 2) y := by
      intro x hx
      have hfx : f x = y := hx
      show f x ∈ fibreStar ρ f (r / 2) y
      rw [hfx]
      exact mem_fibreStar_self ρ f hρ1.1 (half_pos hr) y
    obtain ⟨δ1, hδ1, hδ1sub⟩ :=
      exists_pos_ballAbout_subset_of_isCompact_of_isOpen ρ hρ (f ⁻¹' {y})
        (f ⁻¹' fibreStar ρ f (r / 2) y) (hf.2.2 y) hopen hA
    have hδ1sub' : ∀ w, w ∈ fibreBall ρ f δ1 y → f w ∈ fibreStar ρ f (r / 2) y :=
      fun w hw => hδ1sub hw
    refine ⟨min δ1 (r / 2), lt_min hδ1 (half_pos hr), fun z hyz => ?_⟩
    have hδle1 : min δ1 (r / 2) ≤ δ1 := min_le_left _ _
    have hδle2 : min δ1 (r / 2) ≤ r / 2 := min_le_right _ _
    intro t ht x hx
    have ht' : f ⁻¹' {t} ⊆ fibreBall ρ f (min δ1 (r / 2)) z := ht
    have hxt : f x = t := hx
    have hxδ : x ∈ fibreBall ρ f (min δ1 (r / 2)) z := ht' hx
    obtain ⟨w, hw, hwx⟩ := (mem_fibreBall ρ f _ z x).1 hxδ
    obtain ⟨p, hp⟩ := honto y
    have hpy : p ∈ f ⁻¹' {y} := hp
    have hpδ : p ∈ fibreBall ρ f (min δ1 (r / 2)) z := hyz hpy
    obtain ⟨w', hw', hw'p⟩ := (mem_fibreBall ρ f _ z p).1 hpδ
    have hpw' : ρ p w' < δ1 := by
      rw [hρ1.2.2.1 p w']
      linarith
    have hw'B : w' ∈ fibreBall ρ f δ1 y := (mem_fibreBall ρ f δ1 y w').2 ⟨p, hpy, hpw'⟩
    have hzS : z ∈ fibreStar ρ f (r / 2) y := by
      have h : f w' ∈ fibreStar ρ f (r / 2) y := hδ1sub' w' hw'B
      have hw'z : f w' = z := hw'
      rw [hw'z] at h
      exact h
    have hwS : w ∈ fibreBall ρ f (r / 2) y := hzS hw
    obtain ⟨q, hqy, hqw⟩ := (mem_fibreBall ρ f (r / 2) y w).1 hwS
    exact (mem_fibreBall ρ f r y x).2 ⟨q, hqy, lt_of_le_of_lt (hρ1.2.2.2 q w x) (by linarith)⟩
  -- The covers `𝒱_n = {W_{1/(n+1)}(y)}_{y ∈ Y}` are open covers of `Y`.
  have hcov : ∀ n : ℕ, IsOpenCoverSet
      (Set.range fun y : Y => fibreStar ρ f (1 / ((n : ℝ) + 1)) y) := by
    intro n
    refine ⟨?_, ?_⟩
    · refine isCoverSet_iff_forall_exists.2 fun y => ⟨_, ⟨y, rfl⟩, ?_⟩
      exact mem_fibreStar_self ρ f hρ1.1 (by positivity) y
    · rintro _ ⟨y, rfl⟩
      exact isOpen_fibreStar ρ f hcl _ y (isOpen_fibreBall ρ hρ1 f _ y)
  -- (4.4.13) Locally finite open refinements `𝓑_n` of these covers.
  choose B hBcov hBlf hBref using fun n : ℕ =>
    exists_isOpenCoverSet_locallyFiniteSet_refinement_of_isPerfectMapping f hX hf honto _ (hcov n)
  -- Every `y ∈ V` (V open) lies in some member of `⋃ₙ 𝓑_n` which is contained in `V`.
  have hbase : ∀ V : Set Y, IsOpen V → ∀ y ∈ V, ∃ W ∈ ⋃ n, B n, y ∈ W ∧ W ⊆ V := by
    intro V hV y hyV
    obtain ⟨n₀, hn₀⟩ := hstep8' y V hV hyV
    have hε : 0 < 1 / ((n₀ : ℝ) + 1) := by positivity
    obtain ⟨δ, hδ, hδP⟩ := hstep9 y (1 / ((n₀ : ℝ) + 1)) hε
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt hδ
    obtain ⟨W, hWB, hyW⟩ := isCoverSet_iff_forall_exists.1 (hBcov m).1 y
    obtain ⟨V', ⟨z, rfl⟩, hWV'⟩ := hBref m W hWB
    have hyδ : y ∈ fibreStar ρ f δ z := fibreStar_mono ρ f hm.le z (hWV' hyW)
    refine ⟨W, mem_iUnion.2 ⟨m, hWB⟩, hyW, fun v hv => ?_⟩
    exact hn₀ (hδP z hyδ (fibreStar_mono ρ f hm.le z (hWV' hv)))
  -- `⋃ₙ 𝓑_n` is a base for `Y`.
  have hbaseY : IsBase (⋃ n, B n) := by
    refine ⟨fun U hU => ?_, fun V hV _ => ?_⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.1 hU
      exact (hBcov n).2 U hn
    · refine ⟨{W | W ∈ ⋃ n, B n ∧ W ⊆ V}, fun W hW => by obtain ⟨h1, _⟩ := hW; exact h1, ?_⟩
      ext y
      constructor
      · intro hy
        obtain ⟨W, hW, hyW, hWV⟩ := hbase V hV y hy
        exact mem_sUnion.2 ⟨W, ⟨hW, hWV⟩, hyW⟩
      · intro hy
        obtain ⟨W, hW, hyW⟩ := mem_sUnion.1 hy
        exact hW.2 hyW
  -- Nagata-Smirnov (4.4.7), using regularity of `Y`.
  have hsig : IsSigmaLocallyFiniteSet (⋃ n, B n) := by
    unfold IsSigmaLocallyFiniteSet
    exact ⟨B, hBlf, rfl⟩
  exact (isMetrizable_iff_isRegularSpace_and_exists_isBase_isSigmaLocallyFiniteSet Y).2
    ⟨hYr, ⋃ n, B n, hbaseY, hsig⟩

/-- Engelking 4.4.15. Metrizability is an invariant of perfect mappings, in the sense of
`IsInvariantOf`: if `f : X → Y` is a perfect mapping of `X` onto `Y` and `X` is metrizable, then
`Y` is metrizable. -/
theorem isMetrizable_isInvariantOf_perfectMapping :
    IsInvariantOf (IsMetrizable : SpaceProperty.{u}) perfectMappingClass := by
  intro X Y _ _ f hf _ hsurj hX
  exact isMetrizable_of_isPerfectMapping f hf hsurj hX

end Engelking
