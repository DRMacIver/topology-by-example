import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_10
open Set Topology
namespace Engelking

/-- Engelking 1.1.D.closed-in-I. A subset of the unit interval `I` is closed in `I` exactly when,
viewed as a subset of the real line, it is closed in `ℝ`. -/
theorem isClosed_iff_isClosed_image_val_real (A : Set unitInterval) :
    IsClosed A ↔ IsClosed (Subtype.val '' A : Set ℝ) := by
  -- The inclusion `I ↪ ℝ` is a closed embedding, since `I = [0,1]` is closed in `ℝ`.
  -- A closed embedding carries closed sets exactly to closed sets of its image.
  have hemb : IsClosedEmbedding (Subtype.val : unitInterval → ℝ) :=
    isClosed_Icc.isClosedEmbedding_subtypeVal
  exact hemb.isClosed_iff_image_isClosed

end Engelking
